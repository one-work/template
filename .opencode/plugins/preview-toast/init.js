// OpenCode Web/Desktop GUI 插件：收到 auto-preview 服务端插件写入的 synthetic 消息后，
// 直接在 Web UI 里弹出带「打开预览」按钮的 toast，不依赖手机推送或服务器本机 open 命令。
const plugin = require("@opencode/plugin")

module.exports = plugin.defineWindow((ctx) => {
  const Server = ctx.GetService("Server")
  const Toast = ctx.GetService("Toast")

  let current = null

  function showPreview(metadata) {
    if (!metadata || metadata.source !== "auto-preview") return
    const url = typeof metadata.url === "string" ? metadata.url : ""
    if (!url) return

    if (current) {
      try {
        current.Dismiss()
      } catch {}
    }

    const title = metadata.healthy === false ? "预览地址已生成" : "预览已就绪"
    current = Toast.Show({
      title,
      description: url,
      variant: "success",
      duration: 12,
      actions: [
        { label: "打开预览", openUrl: url, variant: "primary" },
        { label: "关闭", variant: "secondary", run: () => {} },
      ],
    })
  }

  // synthetic 消息以 resume:false 入队时立即触发 session.inbox.enqueued，用于及时弹出 toast。
  Server.OnEvent("session.inbox.enqueued", { allServers: true }).Connect((event) => {
    const item = event && event.data && event.data.item
    if (!item || item.type !== "synthetic") return
    const metadata = item.payload && item.payload.metadata
    showPreview(metadata)
  })

  // 兼容 resume:true 或后续转为 session.synthetic 事件的情况。
  Server.OnEvent("session.synthetic", { allServers: true }).Connect((event) => {
    const metadata = event && event.data && event.data.metadata
    showPreview(metadata)
  })
})
