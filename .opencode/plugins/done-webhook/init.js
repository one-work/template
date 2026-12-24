import plugin from '@opencode/plugin'
import { createConsumer } from '@rails/actioncable'

plugin.defineWindow((ctx) => {
  const Server = ctx.GetService("Server")
  const Http = ctx.GetService("Http")
  const WebSocket = ctx.GetService("WebSocket")
  const Toast = ctx.GetService("Toast")

  class CableWebSocket {
    constructor(url, protocols) {
      const socket = WebSocket.Connect(url, { protocols })
      this.readyState = 0
      this.protocol = "actioncable-v1-json"
      this.send = (data) => socket.Send(data)
      this.close = () => {
        this.readyState = 2
        socket.Close()
      }
      socket.Opened.Connect(() => {
        this.readyState = 1
        this.onopen?.()
      })
      socket.Message.Connect(({ text }) => text && this.onmessage?.({ data: text }))
      socket.Closed.Connect((event) => {
        this.readyState = 3
        this.onclose?.(event)
      })
      socket.Error.Connect((event) => this.onerror?.(event))
    }
  }
  Object.assign(CableWebSocket, { CONNECTING: 0, OPEN: 1, CLOSING: 2, CLOSED: 3 })
  adapters.WebSocket = CableWebSocket

  const url = ctx.options.url ?? "http://127.0.0.1:9293/phased-restart?token=123456"
  const consumer = createConsumer("wss://work.test/cable")
  const monitor = consumer.connection.monitor
  monitor.start = function () {
    this.startedAt = Date.now()
    this.startPolling()
  }
  monitor.stop = function () {
    this.stoppedAt = Date.now()
    this.stopPolling()
  }

  consumer.subscriptions.create({ channel: "Com::LogChannel", room: "room" }, {
    received(data) {
      Toast.Show({
        title: "预览地址",
        description: data.url,
        variant: "success",
        duration: 12,
        actions: [
          { label: "打开预览", openUrl: data.url, variant: "primary" },
          { label: "关闭", variant: "secondary", run: () => {} },
        ],
      })
    },
  })

  for (const type of ["session.execution.succeeded", "session.execution.failed", "session.execution.interrupted"]) {
    Server.OnEvent(type, { allServers: true }).Connect(async (event) => {
      const res = await Http.FetchAsync({
        url,
        method: "POST",
        json: {
          type: event.type,
          sessionID: event.data.sessionID,
          created: event.created,
          error: "error" in event.data ? event.data.error : null,
        },
      })
      if (!res.ok) console.error(`[done-webhook] ${res.status} ${res.text}`.trim())
    })
  }
})
