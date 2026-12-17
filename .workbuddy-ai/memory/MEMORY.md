# OTools 项目长期约定

## 宿主架构方向

- 用户计划把 OTools 宿主技术架构从 Tauri 迁到 NSH 框架。
- 因此新增宿主能力必须优先做成平台无关的抽象：稳定 ABI / service trait / 适配层。不要把关键能力写死在 Tauri、Wry 或 WebView 内部。

## 原生视图窗口

- 因 Kurocat 桌宠由 WebView 实现导致交互问题，用户已选择「路线 4」：宿主需要支持原生视图窗口。
- 目标形态：插件窗口可直接承载 `NSView/SKView` 等原生视图；WebView 只是另一种 View provider，不再是高交互桌面层的唯一实现。
- 第一版建议 macOS native-only：插件 native cdylib 提供 NSView，宿主管理 NSWindow/NSPanel、层级、Space、点击穿透与生命周期；Panel/Settings 可暂留 WebView。
- 所有原生视图操作必须限定主线程；插件 native 库重载/卸载前必须先关闭其视图窗口。
