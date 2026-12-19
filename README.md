<div align="center">
  <img src="docs/screenshots/logo.png" alt="OTools" width="88" />
  <h1>OTools</h1>
  <p><strong>一个平台，替代一整排商业软件。</strong></p>
  <p>免费的桌面版小程序平台 —— 把办公套件、创意设计、开发运维装进同一个工作台，一次装齐 100+ 生产力工具。</p>
  <p>
    <a href="https://otools.lingyun.net">官网</a> ·
    <a href="https://otools.lingyun.net/guide/overview">使用文档</a> ·
    <a href="https://otools.lingyun.net/guide/changelog">更新日志</a> ·
    <a href="https://github.com/ootools/otools-plugin-template">插件模板</a>
  </p>
</div>

---

## OTools 是什么

OTools 是一款**桌面版小程序平台**：宿主负责窗口、Tabs 多任务、文件系统与 MCP 网关，具体功能由一个个可独立安装、可组合的插件提供。

它想解决的问题很简单 —— 你为了写作、看图、剪视频、连数据库、看 Git 仓库，往往要装一整排各自收费、风格各异的软件。OTools 用一套统一的界面和生态把这些能力聚到一起：

- **免费使用**：核心功能免费使用，大部分插件完全免费开源，无订阅、无广告。
- **本地优先**：文档、工程与素材都是本机目录里的普通文件，不需要云账号，随时可迁移；同时支持 WebDAV，可在多设备间同步。
- **原生性能**：Rust 内核，安装包约 20MB；重工具可带 Rust 动态库，把性能上限拉满。
- **一个 MCP 驱动全部**：宿主聚合所有插件的工具能力，Claude Code、Codex、Cursor 等 AI 客户端只需接一个端点，就能跨插件编排任务。
- **跨平台**：Windows、macOS（Apple Silicon / Intel）与 Linux。

## 界面预览

| 工作台 · 插件总览 | 海鹦 Park 插件市场 |
| --- | --- |
| ![OTools 工作台](docs/screenshots/home.png) | ![插件市场](docs/screenshots/plugin-market.png) |

插件以标签页并行运行，随开随用：

| AI Switch · 本地 AI 网关 | 剪贴板历史 |
| --- | --- |
| ![AI Switch](docs/screenshots/ai-switch.png) | ![剪贴板历史](docs/screenshots/clipboard.png) |

| 鲨鱼数据库 · 表结构管理 |
| --- |
| ![鲨鱼数据库](docs/screenshots/dbm.png) |

## 已开源插件

以下插件源码均在本 GitHub 组织下公开，可在插件市场一键安装。按用途分类（持续更新）：

### AI 与创作

| 插件 | 简介 |
| --- | --- |
| [免费模型](https://github.com/ootools/free-model-otools) | 免密直连 OpenCode Zen 网关与 Kilo 免费池：在本地起一个 OpenAI 兼容代理（127.0.0.1:18745/v1），把带指纹 UA / 会话头 / Bearer public 的免密车道封装成标准接口，交给 OTools 自带对话框或其它 OpenAI 客户端免费使用——无需在插件里聊天。 |
| [AI Switch · AI本地网关](https://github.com/ootools/otools-ai-switch) | 统一管理 AI 账号、模型路由和客户端接入，提供本地 AI 接口、用量统计、MCP 与 Skills 管理。 |
| [AI 漫剧创作](https://github.com/ootools/otools-aigv) | Novella：剧本与小说素材解析、角色锁脸、分镜运镜规划、配音与 GPU 硬件加速压制。 |
| [Easel 内容工坊](https://github.com/ootools/otools-easel) | 画像驱动的社媒内容工作台（移植自 ZJU-REAL/Easel）：账号画像、技能库与发现/策划/创作对话，一条工作流做到成稿。 |
| [灵伴 AI 助手](https://github.com/ootools/otools-lingchat) | 基于 LingChat 的独立桌宠助手，使用 Otools AI 与授权的插件数据。 |
| [Toonflow 短剧工坊](https://github.com/ootools/otools-toonflow) | AI 短剧 / 漫剧创作：无限画布、剧本与分镜、角色场景资产、图像与视频生成。内置服务端，离线可用。 |

### 办公与文档

| 插件 | 简介 |
| --- | --- |
| [文档编辑](https://github.com/ootools/otools-puter-documents) | Documents：样式、目录、批注、修订、表格与 docx 导入导出。文档是本机目录里的普通文件，不走任何云账号。 |
| [表格编辑](https://github.com/ootools/otools-puter-spreadsheet) | Spreadsheet：公式、图表、数据透视、条件格式与 xlsx 导入导出。表格是本机目录里的普通文件，不走任何云账号。 |
| [演示文稿](https://github.com/ootools/otools-puter-presentation) | Presentation：幻灯片、母版、动画、图表与 pptx 导入导出。文稿是本机目录里的普通文件，不走任何云账号。 |
| [PDFCraft](https://github.com/ootools/otools-pdfcraft) | PdfCraft：阅读批注、合并拆分、重排加密、表单与签名。 |
| [ZITEXT 编辑器](https://github.com/ootools/otools-zitext) | ZITEXT Editor 的 OTools 插件版：Monaco 多标签编辑器、80+ 语言高亮、分屏、查找替换、文件比较、大文件日志查看器、JSON/XML/YAML 与文本数据工具。记住上次打开的标签页，侧栏可同时挂多个文件夹，选择框默认隐藏 .git/.env 等隐藏项。文件通过宿主读写本机磁盘，完全离线。 |
| [RSCode 代码编辑器](https://github.com/ootools/otools-rscode) | SideX 工作台的 OTools 独立插件版：基于 VS Code workbench 与 Monaco 编辑器，支持原生文件系统读写、多标签编辑、语法高亮、全局搜索与命令面板。终端、扩展宿主、LSP/DAP 与本地 AI Agent 等依赖原生后端的能力在插件版中降级。 |
| [稿纸计算器](https://github.com/ootools/otools-draftcalc) | 稿纸上手写算式自动识别计算：四则、分数、乘方、根号，写完等号即出结果，验算自动打分。 |
| [正则工具箱](https://github.com/ootools/otools-regex) | 正则编写-验证-批量校验一站式工具箱：实时高亮匹配、捕获分组、替换预览、常用正则库与速查表。 |

### 创意设计

| 插件 | 简介 |
| --- | --- |
| [CADCraft](https://github.com/ootools/otools-cadcraft) | CADCraft：命令行式绘图、对象捕捉、图层、标注、填充、图块，以及 DXF 读写与 DWG 打开。 |
| [DesignCraft](https://github.com/ootools/otools-designcraft) | DesignCraft：页面网格、图文框、段落与字符样式、主页母版与导出。 |
| [FigCraft 设计](https://github.com/ootools/otools-figcraft) | FigCraft：画布、自动布局、组件与变体、矢量网络、样式与变量、原型，以及 .figcraft / .fig / SVG 导入与导出。 |
| [VectorCraft](https://github.com/ootools/otools-vectorcraft) | VectorCraft：钢笔贝塞尔、路径运算、渐变网格、图层与导出。 |
| [PhotoCraft](https://github.com/ootools/otools-photocraft) | PhotoCraft：图层、选区、画笔、调整与滤镜、文字、矢量形状，以及 PSD/PNG/JPEG/RAW 等格式读写。 |
| [LightCraft](https://github.com/ootools/otools-lightcraft) | LightCraft：图库管理、评分筛选、RAW 冲图、局部蒙版与预设。 |
| [EffectCraft](https://github.com/ootools/otools-effectcraft) | EffectCraft：合成图层、关键帧、特效与渲染队列。 |
| [FilmCraft](https://github.com/ootools/otools-filmcraft) | FilmCraft：时间线、转场、调色与音频混合。 |
| [SoundCraft](https://github.com/ootools/otools-soundcraft) | SoundCraft：多轨编辑、混音、MIDI、合成器与效果器插件，会话以单个 .scraftz 包存取。 |
| [图像编辑](https://github.com/ootools/otools-puter-ps) | Photo Studio：图层、蒙版、选区、滤镜、调色与批处理。工程与素材是本机目录里的普通文件，不走任何云账号。 |
| [视频剪辑](https://github.com/ootools/otools-puter-video) | Video Studio：时间线剪辑、字幕、特效、转场、调色、关键帧与硬件加速导出。工程与素材是本机目录里的普通文件，不走任何云账号。 |
| [音频编辑](https://github.com/ootools/otools-puter-audio) | Audio Studio：录音、剪辑、修复、混音与母带，带频谱编辑与录音室效果。音频在本机处理，工程与导出文件是本机目录里的普通文件，不走任何云账号。 |
| [3D 建模](https://github.com/ootools/otools-puter-3d) | 3D：建模、雕刻、着色、几何节点、动画与渲染。场景文件是本机目录里的普通文件，不走任何云账号。 |
| [Concat 剪辑](https://github.com/ootools/otools-concat) | 本地优先的快剪视频编辑器：多轨时间线、剪切拼接、变速、文字与滤镜，离线导出 MP4。 |
| [轻图工坊](https://github.com/ootools/otools-image-tools) | 轻松查看、裁剪、调色、压缩和转换图片，也能批量处理并导出 PDF。 |

### 开发与运维

| 插件 | 简介 |
| --- | --- |
| [GitHub 仓库管理](https://github.com/ootools/otools-github) | 用 GitHub 官方 API 浏览公开仓库排行榜、检索仓库、管理自己的仓库；支持 OAuth 设备流登录、README 与文件树查看、Issue 浏览。 |
| [追新](https://github.com/ootools/otools-releasehub) | GitHub 软件更新中心：订阅发行、更新检查、下载与版本管理、Stars、仓库和动态；不含 AI 功能。 |
| [iDescriptor 设备管家](https://github.com/ootools/otools-idescriptor) | 隐私优先的 iOS 设备管理：环境检测与一键修复、设备信息、文件、相册、应用、截图、虚拟定位、刷机与备份。 |
| [IPA 签名](https://github.com/ootools/otools-appsign) | 本地 IPA 重签名工具：证书管理、Apple ID 账户管理、ad-hoc 签名，自动发现 HBuilderX 自定义基座并一键制作。 |
| [EasyConnect 多 VPN](https://github.com/ootools/otools-easyconnect) | 多个 EasyConnect VPN 常驻，独立与统一 SOCKS5、macOS TUN、交互式短信验证码。 |
| [文件共享](https://github.com/ootools/otools-fileshare) | 局域网文件互传：手机浏览器免装直连，断点续传满速下载，支持文件夹打包、文本分享与上传。 |
| [LocalSend · 局域网互传](https://github.com/ootools/otools-localsend) | LocalSend 协议 v2 兼容的局域网互传：与手机、电脑上的官方 LocalSend 互相发现并收发文件与文本。 |
| [Ziplark 压缩管理](https://github.com/ootools/otools-ziplark) | Ziplark 归档引擎的 OTools 插件版：ZIP / RAR5 / 7z / tar / ISO / DEB / RPM / CAB / PKG 等格式的查看、预览、校验、解压与创建，支持 AES-256、分卷、多卷 RAR、归档比较与哈希。归档运算全部在插件原生库本地完成，文件选择走宿主 SDK 的页面内文件树，完全离线。 |
| [图床](https://github.com/ootools/otools-imagehost) | 多图床上传与管理：匿名免费图床、Imgur/SM.MS/GitHub，以及自建阿里云 OSS、腾讯云 COS、七牛云、AWS S3 兼容存储。 |

### 系统工具

| 插件 | 简介 |
| --- | --- |
| [剪贴板历史](https://github.com/ootools/otools-clipboard) | 保存文本与图片剪贴板历史，支持搜索、置顶、暂停，以及通过宿主按需同步。 |
| [屏幕取色](https://github.com/ootools/otools-colorpicker) | 启动即进入原生全屏取色并自动复制，手动打开面板查看色卡、格式和最近颜色。 |
| [屏幕标注](https://github.com/ootools/otools-screendraw) | 快捷键或托盘一键唤起全屏透明标注层，画笔、荧光笔、图形、激光笔直接在任意应用上作画，支持点击穿透、白板模式与标注截图复制。 |
| [空间透镜](https://github.com/ootools/otools-spacelens) | SpaceSniffer 式磁盘空间分析：树图实时呈现文件夹与文件大小，支持下钻、打开文件夹与分类筛选。 |
| [虚拟机](https://github.com/ootools/otools-vm) | 在 Apple 芯片上跑 Windows 与 Linux 桌面虚拟机，共享目录、剪贴板、窗口自适应分辨率。 |
| [人体保养中心](https://github.com/ootools/otools-live) | 把喝水、护眼、吃药这些反复发生的小事管起来：循环或定点提醒、打卡与今日统计、桌面迷你窗，以及到点前居中的自定义提醒窗。 |

### 生活与效率

| 插件 | 简介 |
| --- | --- |
| [岁纪 · 万年历与倒数日](https://github.com/ootools/otools-almanac) | 离线万年历与倒数日：1900–2100 农历干支、二十四节气、黄历宜忌、法定节假日调休，加上公历/农历重复的纪念日倒数与正数。 |
| [朝夕 · 倒数日](https://github.com/ootools/otools-daymark) | 记录生日、纪念日、考试等重大日子：倒数/正数、阳历与农历（可直接选农历年月日）、按周/月/季度/年及每 N 个周期重复、分类提醒、置顶归档，并可手动开启一个常驻桌面小悬浮窗。数据仅存本机，完全离线。 |
| [月汐 · 经期管理](https://github.com/ootools/otools-period) | 私密离线的经期记录与预测：智能日历、症状情绪体温日志、周期洞察、贴心提醒与数据备份。 |
| [诗笺 · 唐诗三百首](https://github.com/ootools/otools-tangshi) | 离线唐诗三百首全编：每日一诗、六体分类、即时检索、题解注释译文赏析、收藏与复制，宣纸水墨双主题。 |
| [汇澜 · 实时汇率换算](https://github.com/ootools/otools-rates) | 实时汇率换算与牌价走势：166 种货币双向换算、涨跌幅、历史走势图与离线缓存；数据来自公开免费源，仅供参考。 |
| [股票工作台](https://github.com/ootools/otools-stock) | A股为主，兼顾港股和美股：自选分组、行情刷新、分时K线、价格提醒与本地持股记账。 |
| [心愿存折](https://github.com/ootools/otools-wish-book) | 心愿存折：八种贴纸、八色彩色星与金银钻石星、逐颗金币音效、组合跨页兑换、预设加星规则、历史追溯、成长统计、A4 奖状及本地语音播报，支持本机和云端存档。 |
| [翻译集合](https://github.com/ootools/otools-fanyi) | 九大在线翻译入口：顶部标签切换、站点开关配置；百度/搜狗/必应支持预填，其他站提供手动粘贴及浏览器兜底。 |
| [L站社区](https://github.com/ootools/otools-linuxdo) | 匿名浏览 LINUX DO（linux.do）分类、最新、热门与精选主题及回复；被 Cloudflare 盾拦截时可用自己浏览器的 cf_clearance 自救。 |
| [V2EX 社区](https://github.com/ootools/otools-v2ex) | 浏览 V2EX 节点与最新、最热主题；用 Personal Access Token 登录后可看提醒与个人资料。 |

### 影音与娱乐

| 插件 | 简介 |
| --- | --- |
| [UniPlayer 播放器](https://github.com/ootools/otools-uniplayer) | 在 OTools 标签页播放本地视频，独立实例、续播与音轨字幕。 |
| [悠悠乐听](https://github.com/ootools/otools-yoyomusic) | 本地音乐播放器：曲库/歌单/歌词/桌面歌词/9 种音频可视化/均衡器。 |
| [咔咔贴](https://github.com/ootools/otools-kakatie) | 咔咔贴是一台装进 OTools 的大头贴机：真实摄像头取景、单拍定格，套上内置的真实透明相框即刻成片，照片只存本机、不上传。 |
| [黑猫桌面宠物](https://github.com/ootools/otools-kurocat) | 透明置顶的桌宠：多猫独立窗口与一键屏幕排列，6 款猫用上游原版 3D 引擎、大肥鱼用上游完整 2D 引擎（原版尾巴/鼠标/键盘），键鼠陪伴、可扩展场景系统（空闲随机切换偷推杯子/玩毛线球/捉老鼠，一动就装无辜）、AI 定制皮肤、AI 编程进度气泡，内置宿主 MCP 工具并支持 YoYoCode 一键接入。 |
| [圣诞记忆树](https://github.com/ootools/otools-christmas-tree) | 高保真 3D 交互圣诞树：发光粒子、彩灯、雪花与拍立得记忆画廊；可打开本机文件夹把照片挂上树，支持聚合/散开、可选手势捏合放大照片，并内置圣诞铃音与选中音效。 |
| [斗地主](https://github.com/ootools/otools-doudizhu) | 经典三人斗地主:叫分定地主、炸弹春天倍数结算;easy/normal 规则 AI,hard 档 DouZero 神经网络强 AI,完全离线。 |
| [飞行棋](https://github.com/ootools/otools-feixingqi) | 2-4 人本机飞行棋：掷 6 起飞、跳格与飞线捷径、撞机返回；海洋/热带雨林/沙漠三大主题背景故事。 |
| [五子棋](https://github.com/ootools/otools-gomoku) | 双人对弈与电脑对手，15 路标准棋盘，流畅的 AI 对战。 |
| [几猫港区 · 国产3A大作](https://github.com/ootools/otools-jimao) | 「几猫港区」单文件 3D 第一人称射击游戏（开发体验版）的 OTools 插件封装。切断堆场、仓库、码头三处中继后撤离，含主菜单、行动简报、画质/灵敏度/FOV 设置、键鼠与触屏及手柄操作。整个游戏内联于单个 HTML（three.js 已打包在内），无需联网、无外部资源，默认以标签页（tabs）全屏打开，方便运行。 |
| [公主换装乐园](https://github.com/ootools/otools-princess) | 给 3-8 岁孩子的公主换装游戏：50 位主题公主、118 件独立造型部件，发型/礼服/上衣/头饰/道具分层自由搭配，实时预览、套装加成、转盘抽奖、相册收藏。 |
| [贪吃蛇](https://github.com/ootools/otools-snake) | 经典贪吃蛇，键盘、触摸滑动，还可用摄像头手势隔空操控。 |
| [围棋](https://github.com/ootools/otools-weiqi) | 双人对弈 + 人机电脑对弈（入门陪练 AI）+ 名局 SGF 排盘 + 交互式玩法介绍，从入门到复盘。 |
| [中国象棋](https://github.com/ootools/otools-xiangqi) | 双人对弈 + 名局棋谱排盘 + 自由摆盘，内置完整规则引擎的桌面象棋。 |

## 快速开始

1. 前往 [官网](https://otools.lingyun.net) 获取对应平台的安装包（当前提供内测版）。
2. 打开工作台，在「插件市场」中搜索并一键安装所需插件；也可导入本地 `.oplg` 插件包。
3. 插件以标签页并行运行，常用功能可 pin 到首页；AI 客户端接入宿主 MCP 网关后即可跨插件编排任务。

更多用法见 [使用文档](https://otools.lingyun.net/guide/overview) 与 [更新日志](https://otools.lingyun.net/guide/changelog)。

## 开发插件

想自己写一个插件，或从上游软件移植？从 [otools-plugin-template](https://github.com/ootools/otools-plugin-template) 起步 —— 模板已包含宿主桥、`plugin.json` 清单、打包/校验脚本和「打 tag 即发布」的 CI，覆盖纯前端与 Rust + WASM + egui 两种模式。

- [开发者模式文档](https://otools.lingyun.net/guide/dev) —— 创建、绑定、调试与构建插件
- [OTools API](https://otools.lingyun.net/guide/otools-api) —— 运行时能力、系统接口、Native 调用与本地存储
- [工程兼容与迁移](https://otools.lingyun.net/guide/migration) —— 已有 Tauri 工程同时兼容独立发布与插件发布

## 关于本仓库

本仓库存放 OTools 宿主与插件的**发布工程**（GitHub Actions 工作流与构建辅助脚本），不存放产品业务源码；产品与各插件源码在上面的链接中。维护者需要的发布流程、tag 约定、签名与插件市场同步说明见 [PUBLISH.md](PUBLISH.md)。

### 插件市场后端（xycloud）

插件市场的服务端（发布/列表/上下架接口、`xy_otools_plugin*` 表）在独立的 xystack 仓库，不在本仓库：

- 仓库：`git@github.com:starideas/xystack.git`（多子项目仓库）
- 后端目录：`back-end/xycloud`（相对本仓库根约为 `../../xystack/back-end/xycloud`）
- 插件市场代码：`app/_app/otools/`（controller/Plugin.php、service/Publisher.php、install/ 迁移）
- 提交时在该仓库根显式指定路径 `git add back-end/xycloud/...`，不要用 `git add -A`。
- 接口：`POST /api/v1/otools/plugin/publish`（发布）、`GET .../plugin/lists`（列表）、`POST .../plugin/unpublish`（下架）。

