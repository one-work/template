import { Plugin } from '@opencode/plugin'

const HOOK_URL = 'https://one.work/opencode/done'
const SECRET = "your-shared-secret"

export default Plugin.define({
  id: 'done-webhook',
  setup(ctx) {
    const controller = new AbortController()

    void (async () => {
      for await (const event of ctx.event.subscribe({
        types: [
          'session.execution.succeeded',
          'session.execution.failed',
          'session.execution.interrupted'
        ],
        signal: controller.signal
      })) {
        const sessionID = event.data.sessionID
        const res = await fetch(HOOK_URL, {
          method: 'POST',
          headers: {
            "content-type": "application/json",
            "x-webhook-secret": SECRET,
          },
          body: JSON.stringify({
            type: event.type,
            sessionID,
            created: event.created,
            error: "error" in event.data ? event.data.error : null,
          })
        })
        const text = await res.text()

        // 写回对话框：只追加消息，不唤醒 agent
        await ctx.session.synthetic({
          sessionID,
          id: `msg_webhook-${event.id ?? event.created}`, // 幂等 key，重试不会重复插入（必须以 msg_ 开头）
          text: text || `webhook ${res.status}`,
          description: "webhook",
          metadata: { source: "done-webhook", status: res.status },
          resume: false
        })
      }
    })().catch((error) => {
      console.error("[done-webhook] failed:", error)
    })

    return () => controller.abort()
  }
})
