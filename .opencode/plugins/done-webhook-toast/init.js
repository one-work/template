const plugin = require('@opencode/plugin')

module.exports = plugin.defineWindow((ctx) => {
  const Server = ctx.GetService('Server')
  const Toast = ctx.GetService('Toast')

  Server.OnEvent('rpc.done.webhook.completed').Connect((event) => {
    const data = event.data?.sessionID ? event.data : event.data?.data
    if (!data?.sessionID) return

    Toast.Show({
      title: '已生成报告',
      description: '报告已生成，可以打开 Rails 后台查看。',
      variant: 'success',
      duration: 12,
      actions: [
        {
          label: '打开 Rails 后台',
          openUrl: 'https://one.work',
        },
      ],
    })
  })
})
