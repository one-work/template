import fs from "node:fs"
import path from "node:path"
import { spawn } from "node:child_process"
import { Plugin } from "@opencode/plugin"

// 模型回复成功后：重启 Rails 服务（Puma 热重启）并推送预览地址。
// 可用环境变量：
//   OPENCODE_PREVIEW_URL                 直接指定预览地址（最高优先级）
//   OPENCODE_PREVIEW_PORT                沙箱内 Rails 端口，默认 3000
//   OPENCODE_PREVIEW_DOMAIN              AGS 域名，默认 ap-guangzhou.tencentags.com
//   OPENCODE_PREVIEW_RESTART             off 可关闭重启，默认 auto
//   OPENCODE_PREVIEW_RESTART_COMMAND     自定义重启命令（如 bin/rails restart）
// 默认按腾讯云 AGS(E2B) 的端口域名规则生成预览地址：
// https://{port}-{sandboxID}.{domain}
const DEFAULT_AGS_DOMAIN = "ap-guangzhou.tencentags.com"
const LOCAL_PREVIEW_URL = "http://work.test"
const DEFAULT_PORTS = ["3000", "3003"]
const RESTART_DELAY_MS = 600
const HEALTH_TIMEOUT_MS = 12_000
const HEALTH_INTERVAL_MS = 200

const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms))
const env = (name) => (process.env[name] ?? "").trim()

function readText(file) {
  try {
    return fs.readFileSync(file, "utf8").trim()
  } catch {
    return ""
  }
}

function sandboxID() {
  const fromEnv =
    env("E2B_SANDBOX_ID") ||
    env("OPENCODE_SANDBOX_ID") ||
    env("SANDBOX_ID")
  if (fromEnv) return fromEnv

  // E2B / AGS 也会把默认信息写到 /run/e2b 下，容器入口进程不一定带环境变量
  for (const file of ["/run/e2b/.E2B_SANDBOX_ID", "/run/e2b/sandbox_id"]) {
    const id = readText(file)
    if (id) return id
  }
  return ""
}

export function resolvePreviewURL() {
  const configured = env("OPENCODE_PREVIEW_URL") || env("PREVIEW_URL")
  if (configured) return configured.replace(/\/+$/, "")

  const id = sandboxID()
  if (id) {
    const rawDomain =
      env("OPENCODE_PREVIEW_DOMAIN") ||
      env("PREVIEW_DOMAIN") ||
      env("E2B_DOMAIN") ||
      DEFAULT_AGS_DOMAIN
    const domain = rawDomain
      .replace(/^https?:\/\//, "")
      .replace(/\/+$/, "")
    const port = env("OPENCODE_PREVIEW_PORT") || "3000"
    return `https://${port}-${id}.${domain}`
  }

  // 本地开发（puma-dev 映射 work.test，run-pty 里 rails 监听 3003）
  return (env("OPENCODE_PREVIEW_LOCAL_URL") || LOCAL_PREVIEW_URL).replace(/\/+$/, "")
}

function healthURLs(previewUrl) {
  const explicit = env("OPENCODE_PREVIEW_HEALTH_URL")
  if (explicit) return [explicit]

  const urls = []
  const configuredPort = env("OPENCODE_PREVIEW_PORT")
  const ports = configuredPort ? [configuredPort] : []
  for (const port of DEFAULT_PORTS) {
    if (!ports.includes(port)) ports.push(port)
  }

  if (/^https?:\/\/(127\.0\.0\.1|localhost)(:|\/|$)/.test(previewUrl)) {
    urls.push(`${previewUrl}/up`, `${previewUrl}/`)
  }
  for (const port of ports) {
    urls.push(`http://127.0.0.1:${port}/up`, `http://127.0.0.1:${port}/`)
  }
  return [...new Set(urls)]
}

async function fetchWithTimeout(url, options = {}, timeoutMs = 3000) {
  const controller = new AbortController()
  const timer = setTimeout(() => controller.abort(), timeoutMs)
  try {
    return await fetch(url, { ...options, signal: controller.signal })
  } finally {
    clearTimeout(timer)
  }
}

async function waitForHealthy(previewUrl, timeoutMs = HEALTH_TIMEOUT_MS) {
  const urls = healthURLs(previewUrl)
  const deadline = Date.now() + timeoutMs
  let lastError = ""

  while (Date.now() < deadline) {
    for (const url of urls) {
      try {
        const res = await fetchWithTimeout(url, { method: "GET", redirect: "manual" }, 2000)
        if (res.status >= 200 && res.status < 400) {
          return { ok: true, url, status: res.status }
        }
        lastError = `${url} -> ${res.status}`
      } catch (error) {
        lastError = `${url} -> ${error?.message ?? error}`
      }
    }
    await sleep(HEALTH_INTERVAL_MS)
  }

  return { ok: false, url: null, error: lastError }
}

function runCommand(command, cwd, timeoutMs = 30_000) {
  return new Promise((resolve, reject) => {
    const child = spawn(command, {
      cwd,
      shell: true,
      env: process.env,
      stdio: ["ignore", "ignore", "pipe"],
    })
    let stderr = ""
    let settled = false

    const timer = setTimeout(() => {
      if (settled) return
      settled = true
      try {
        child.kill("SIGTERM")
      } catch {}
      reject(new Error(`command timed out after ${timeoutMs}ms`))
    }, timeoutMs)

    child.stderr?.on("data", (chunk) => {
      stderr += chunk.toString()
      if (stderr.length > 2000) stderr = stderr.slice(-2000)
    })
    child.on("error", (error) => {
      if (settled) return
      settled = true
      clearTimeout(timer)
      reject(error)
    })
    child.on("exit", (code, signal) => {
      if (settled) return
      settled = true
      clearTimeout(timer)
      if (code === 0) resolve()
      else reject(new Error(`exit ${code ?? signal}: ${stderr.trim()}`))
    })
  })
}

async function restartServer(directory) {
  const mode = (env("OPENCODE_PREVIEW_RESTART") || "auto").toLowerCase()
  if (["off", "false", "0", "none", "disabled"].includes(mode)) {
    return { restarted: false, detail: "disabled" }
  }

  const command = env("OPENCODE_PREVIEW_RESTART_COMMAND")
  if (command) {
    try {
      await runCommand(command, directory)
      return { restarted: true, detail: "custom command" }
    } catch (error) {
      console.error("[auto-preview] restart command failed:", error)
      return { restarted: false, detail: "custom command failed" }
    }
  }

  // Puma 控制端点：production 配置 no_token；development 配置 token 123456。
  // 带 token 访问 production 也会被忽略查询参数并放行。
  const control = env("OPENCODE_PREVIEW_CONTROL_URL")
  const controlURLs = control
    ? [`${control.replace(/\/+$/, "")}/phased-restart`]
    : [
        "http://127.0.0.1:9293/phased-restart?token=123456",
        "http://127.0.0.1:9293/phased-restart",
      ]

  for (const url of controlURLs) {
    try {
      const res = await fetchWithTimeout(url, { method: "GET" }, 2500)
      if (res.ok) {
        return { restarted: true, detail: "puma phased-restart" }
      }
    } catch {
      // 继续尝试下一个地址/回退方案
    }
  }

  // 回退：按 pidfile 给 Puma 发 SIGUSR1（phased restart）
  for (const rel of ["tmp/pids/puma.pid", "tmp/pids/server.pid"]) {
    const pid = Number(readText(path.join(directory, rel)))
    if (!Number.isInteger(pid) || pid <= 1) continue
    try {
      process.kill(pid, "SIGUSR1")
      return { restarted: true, detail: "SIGUSR1" }
    } catch {}
  }

  return { restarted: false, detail: "no running puma found" }
}

async function isChildSession(ctx, sessionID) {
  try {
    const session = await ctx.session.get({ sessionID })
    return Boolean(session?.parentID)
  } catch {
    return false
  }
}

async function handleSuccess(ctx, event) {
  const sessionID = event.data?.sessionID
  if (!sessionID) return
  if (await isChildSession(ctx, sessionID)) return

  const url = resolvePreviewURL()
  const restart = await restartServer(ctx.location.directory)
  if (restart.restarted) await sleep(RESTART_DELAY_MS)
  // 没触发重启时最多等 1.5 秒：服务已在则立即通过，避免本地没开服务时每次都卡 12 秒
  const health = await waitForHealthy(url, restart.restarted ? HEALTH_TIMEOUT_MS : 1500)

  const eventKey = event.id ?? event.created
  await ctx.session.synthetic({
    sessionID,
    id: `msg_preview-${eventKey}`,
    text: restart.restarted
      ? `预览已就绪：${url}`
      : `预览地址：${url}`,
    description: health.ok ? "应用预览" : "预览地址",
    metadata: {
      source: "auto-preview",
      url,
      restarted: restart.restarted,
      restart: restart.detail,
      healthy: health.ok,
    },
    resume: false,
  })

  // 如果用户注册了 OpenCode Mobile 推送，则同时把预览地址推到手机
  if (typeof ctx.experimental?.push?.send === "function") {
    try {
      await ctx.experimental.push.send({
        id: `preview-${eventKey}`,
        sessionID,
        title: "预览已就绪",
        body: url,
      })
    } catch (error) {
      console.error("[auto-preview] push failed:", error)
    }
  }
}

export default Plugin.define({
  id: "auto-preview",
  setup(ctx) {
    const controller = new AbortController()
    // 串行处理，避免连续事件同时触发重启和消息乱序
    let queue = Promise.resolve()

    void (async () => {
      for await (const event of ctx.event.subscribe({
        types: ["session.execution.succeeded"],
        signal: controller.signal,
      })) {
        queue = queue
          .then(() => handleSuccess(ctx, event))
          .catch((error) => {
            if (!controller.signal.aborted) {
              console.error("[auto-preview] failed to handle event:", error)
            }
          })
      }
    })().catch((error) => {
      if (!controller.signal.aborted) {
        console.error("[auto-preview] subscription failed:", error)
      }
    })

    return () => controller.abort()
  },
})
