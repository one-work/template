import { Plugin } from "@opencode/plugin"

export default Plugin.define({
  id: "ask-form",
  setup(ctx) {
    const controller = new AbortController()

    // 记下「哪个表单属于哪个会话」，避免收到别的会话的回复
    const pending = new Map()

    void (async () => {
      for await (const event of ctx.event.subscribe({
        types: [
          "session.execution.succeeded",
          "form.replied",
          "form.cancelled",
        ],
        signal: controller.signal,
      })) {
        // 1) 回答完成后，弹出表单
        if (event.type === "session.execution.succeeded") {
          const sessionID = event.data.sessionID
          if (!sessionID) continue

          const form = await ctx.session.form.create({
            sessionID,
            title: "要把这次结果推送到 Rails 吗？",
            metadata: { source: "ask-form" },
            fields: [
              {
                key: "target",
                type: "string",
                title: "接收地址",
                description: "Rails 侧的 webhook URL",
                format: "uri",
                required: true,
                default: "https://your-app.example.com/opencode/done",
              }
            ]
          })
          pending.set(form.id, sessionID)
          continue
        }

        // 2) 用户提交 / 取消表单
        const formID = event.data.id
        const sessionID = pending.get(formID)
        if (!sessionID) continue
        pending.delete(formID)

        if (event.type === "form.replied") {
          const a = event.data.answer
          const lines = [
            "已收到表单：",
            `- 地址：${String(a.target ?? "")}`,
            `- 附带 diff：${a.includeDiff ? "是" : "否"}`,
          ]
          if (a.note) lines.push(`- 备注：${String(a.note)}`)
          lines.push("", "[打开 Rails 后台](https://your-app.example.com/admin)")

          await ctx.session.synthetic({
            sessionID,
            text: lines.join("\n"),
            description: "表单结果",
            metadata: { source: "ask-form" },
            resume: false,
          })
        } else {
          await ctx.session.synthetic({
            sessionID,
            text: "已取消推送。",
            description: "表单结果",
            resume: false,
          })
        }
      }
    })().catch(() => {})

    return () => controller.abort()
  }
})
