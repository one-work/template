const plugin = require('@opencode/plugin')

module.exports = plugin.defineWindow((ctx) => {
  const Server = ctx.GetService('Server')
  const Toast = ctx.GetService('Toast')

  Server.OnEvent('rpc.done.webhook.completed').Connect((event) => {
    const data = event.data?.sessionID ? event.data : event.data?.data
    if (!data?.sessionID) return

    Toast.Show({
      title: '预览服务重启成功',
      description: '点击链接预览最新改动',
      variant: 'success',
      duration: 30,
      actions: [
        {
          label: '打开预览链接',
          openUrl: data.url
        },
      ],
    })
  })
})
