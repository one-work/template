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
        // 1) 回答完成后，弹出带预览链接的表单
        if (event.type === "session.execution.succeeded") {
          const sessionID = event.data.sessionID
          if (!sessionID) continue

          const form = await ctx.session.form.create({
            sessionID,
            title: "查看结果预览",
            metadata: { source: "ask-form" },
            fields: [
              {
                key: "preview",
                type: "external",
                url: "https://one.work",
                title: "打开预览",
                description: "点击查看本次结果的预览页面",
              }
            ]
          })
          pending.set(form.id, sessionID)
          continue
        }

        // 2) 用户点击预览链接 / 取消表单
        const formID = event.data.id
        const sessionID = pending.get(formID)
        if (!sessionID) continue
        pending.delete(formID)

        if (event.type === "form.replied") {
          await ctx.session.synthetic({
            sessionID,
            text: "已打开预览链接：https://one.work",
            description: "表单结果",
            metadata: { source: "ask-form" },
            resume: false,
          })
        } else {
          await ctx.session.synthetic({
            sessionID,
            text: "已关闭预览。",
            description: "表单结果",
            resume: false,
          })
        }
      }
    })().catch(() => {})

    return () => controller.abort()
  }
})
