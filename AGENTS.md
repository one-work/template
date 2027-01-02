本项目是基于 Rails Engine 的单体模块化架构，依赖的 engine 位于 engine 目录下；
engine 里提供了大多数通用功能，开发时不要直接修改 engine 下的代码，而是采用在主项目下 override 的方式进行拓展和开发；
技术栈是原教旨 rails 技术栈，采用纯 css 库和基于 stimulus/turbo 的前端；

## 模型(Model)
* 先在对应 Model 中定义 attribute，后通过 bin/rails g rails_com:migrations 生成迁移

## Controller
* Controller override 在 controller_prepends 目录下定义同路径文件；

## Views
* erb 的 override 在项目内创建同路径的 erb 文件即可，渲染的时候会项目下的同名文件优先级高于 engine 目录下；

## UI
* 所用 CSS 和 Javascript 参考：https://github.com/one-work/rails_ui

## 注意事项

* 严格遵循 MVC 架构，不要轻易新建这三种结构以外的文件, 可先熟悉常规用法;
* 依赖环境已安装，不要新增其他依赖；
* 开发完成后，opencode 会自动触发项目重启用于预览；
