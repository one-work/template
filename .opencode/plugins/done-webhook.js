import { Plugin } from "@opencode/plugin"

// 仅在显式配置 OPENCODE_DONE_WEBHOOK_URL 时启用，避免请求不存在的端点产生 404 噪音。
// OPENCODE_DONE_WEBHOOK_SECRET 用于 x-webhook-secret 请求头（可选）。
export default Plugin.define({
  id: "done-webhook",
  setup(ctx) {
    const url = (process.env.OPENCODE_DONE_WEBHOOK_URL ?? "").trim()
    if (!url) return

    const secret = (process.env.OPENCODE_DONE_WEBHOOK_SECRET ?? "").trim()
    const controller = new AbortController()

    void (async () => {
      for await (const event of ctx.event.subscribe({
        types: [
          "session.execution.succeeded",
          "session.execution.failed",
          "session.execution.interrupted",
        ],
        signal: controller.signal,
      })) {
        try {
          const sessionID = event.data.sessionID
          const headers = { "content-type": "application/json" }
          if (secret) headers["x-webhook-secret"] = secret

          const res = await fetch(url, {
            method: "POST",
            headers,
            body: JSON.stringify({
              type: event.type,
              sessionID,
              created: event.created,
              error: "error" in event.data ? event.data.error : null,
            }),
            signal: controller.signal,
          })
          const text = await res.text()

          if (!res.ok) {
            console.error(`[done-webhook] ${res.status} ${text}`.trim())
            continue
          }
          if (!text.trim()) continue

          // 写回对话框：只追加消息，不唤醒 agent
          await ctx.session.synthetic({
            sessionID,
            id: `msg_webhook-${event.id ?? event.created}`, // 幂等 key（必须以 msg_ 开头）
            text,
            description: "webhook",
            metadata: { source: "done-webhook", status: res.status },
            resume: false,
          })
        } catch (error) {
          if (controller.signal.aborted) return
          console.error("[done-webhook] failed:", error)
        }
      }
    })()

    return () => controller.abort()
  },
})
