import { Plugin } from '@opencode/plugin'
import { createConsumer } from '@rails/actioncable'

export default Plugin.define({
  id: 'done-webhook',
  setup(ctx) {
    const url = (process.env.OPENCODE_DONE_WEBHOOK_URL ?? "http://127.0.0.1:9293/phased-restart?token=123456").trim()
    if (!url) return

    const secret = (process.env.OPENCODE_DONE_WEBHOOK_SECRET ?? "").trim()
    const controller = new AbortController()
    const Toast = ctx.GetService('Toast')
    const consumer = createConsumer("wss://work.test/cable")

    (async () => {
      for await (const event of ctx.event.subscribe({
        types: [
          'session.execution.succeeded',
          'session.execution.failed',
          'session.execution.interrupted'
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
            signal: controller.signal
          })
          const text = await res.text()

          if (!res.ok) {
            console.error(`[done-webhook] ${res.status} ${text}`.trim())
            continue
          }
          if (!text.trim()) continue

          consumer.subscriptions.create({ channel: 'Com::LogChannel', room: 'room' }, {
            received(data) {
              Toast.Show({
                title,
                description: data.url,
                variant: "success",
                duration: 12,
                actions: [
                  { label: "打开预览", openUrl: data.url, variant: "primary" },
                  { label: "关闭", variant: "secondary", run: () => {} }
                ]
              })
            }
          })
        } catch (error) {
          if (controller.signal.aborted) return
          console.error("[done-webhook] failed:", error)
        }
      }
    })()

    return () => controller.abort()
  }
})
