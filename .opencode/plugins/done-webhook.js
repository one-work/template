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
        const res = await fetch(HOOK_URL, {
          method: 'POST',
          headers: {
            "content-type": "application/json",
            "x-webhook-secret": SECRET,
          },
          body: JSON.stringify({
            type: event.type,
            sessionID: event.data.sessionID,
            created: event.created,
            error: "error" in event.data ? event.data.error : null,
          })
        })
        const text = await res.text()

        // 写回对话框：只追加消息，不唤醒 agent
        await ctx.session.synthetic({
          sessionID,
          id: `webhook-${event.id ?? event.created}`, // 幂等 key，重试不会重复插入
          text: text || `webhook ${res.status}`,
          description: "webhook",
          metadata: { source: "done-webhook", status: res.status },
          resume: false
        })
      }
    })().catch(() => {})

    return () => controller.abort()
  }
})
