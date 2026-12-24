import { Plugin } from '@opencode/plugin'
import { createConsumer } from '../lib/actioncable.esm'

export default Plugin.define({
  id: 'done-webhook',
  async setup(ctx) {
    const url = (process.env.OPENCODE_DONE_WEBHOOK_URL ?? "http://127.0.0.1:9293/phased-restart?token=123456").trim()
    if (!url) return

    const rpc = await ctx.rpc.register({
      id: 'done.webhook',
      methods: {},
      events: {
        completed: {
          schema: {
            type: 'object',
            properties: {
              sessionID: { type: 'string' },
            },
            required: ['sessionID'],
          },
        },
      },
    }, {})

    const secret = (process.env.OPENCODE_DONE_WEBHOOK_SECRET ?? "").trim()
    const controller = new AbortController()
    const consumer = createConsumer('wss://work.test/cable')

    void (async () => {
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
          }

          consumer.subscriptions.create({ channel: 'Com::PingChannel' }, {
            received(data) {
              rpc.events.emit('completed', { sessionID: sessionID, url: data.url })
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
