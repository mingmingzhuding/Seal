# Seal HarmonyOS 移植项目

## 项目简介

Seal 是一款功能强大的视频/音频下载器，本项目将其从 Android 平台移植到 HarmonyOS 平台。

## 功能特性

### 核心功能
- 📥 **视频/音频下载** - 支持从各大视频平台下载内容
- 📝 **元数据嵌入** - 自动嵌入视频信息和封面
- 📋 **批量下载** - 支持播放列表一键下载
- 🎯 **自定义命令** - 通过模板执行自定义下载命令
- 📊 **下载管理** - 完善的任务管理和进度显示

### 界面特点
- 🎨 **Material Design** - 现代化的 UI 设计
- 🌓 **深色模式** - 支持亮色/暗色主题切换
- 📱 **响应式布局** - 适配手机和平板设备

## 项目结构

```
seal-Harmony/
├── docs/                           # 项目文档
│   └── README.md                   # 详细功能说明
├── entry/                          # 主模块
│   └── src/main/
│       ├── ets/
│       │   ├── pages/              # 页面组件
│       │   │   ├── Index.ets       # 主页
│       │   │   ├── DownloadPage.ets
│       │   │   ├── VideoListPage.ets
│       │   │   ├── TaskListPage.ets
│       │   │   ├── SettingsPage.ets
│       │   │   └── AboutPage.ets
│       │   ├── components/         # 可复用组件
│       │   ├── model/              # 数据模型
│       │   │   ├── VideoInfo.ets   # 视频信息模型
│       │   │   ├── DownloadTask.ets # 下载任务模型
│       │   │   └── Settings.ets    # 设置模型
│       │   ├── utils/              # 工具类
│       │   │   └── DownloadUtil.ets # 下载工具
│       │   ├── constants/          # 常量定义
│       │   │   └── Constants.ets
│       │   └── entryability/
│       │       └── EntryAbility.ets # 应用入口
│       └── resources/
│           └── base/
│               ├── element/        # 字符串资源
│               ├── color/          # 颜色资源
│               ├── media/          # 媒体资源
│               └── profile/        # 配置文件
├── app.json5                       # 应用配置
└── README.md                       # 本文件
```

## 技术栈

| 层级 | 技术 |
|------|------|
| 开发语言 | ArkTS (TypeScript) |
| UI 框架 | ArkUI |
| 状态管理 | @State, @StorageLink |
| 路由导航 | @ohos.router |
| 数据存储 | Preferences, 关系型数据库 |
| 网络请求 | @ohos.net.http |
| 后台任务 | WorkScheduler |

## 与 Android 版本的对应关系

### 代码映射

| Android (Kotlin) | HarmonyOS (ArkTS) |
|-----------------|------------------|
| MainActivity.kt | EntryAbility.ets + Index.ets |
| App.kt | EntryAbility.ets onCreate |
| Downloader.kt | 待实现 (DownloadManager) |
| DownloadUtil.kt | DownloadUtil.ets |
| VideoInfo.kt | VideoInfo.ets |
| DownloadPageV2.kt | Index.ets |
| VideoListPage.kt | VideoListPage.ets |
| TaskListPage.kt | TaskListPage.ets |
| SettingsPage.kt | SettingsPage.ets |

### 架构对比

**Android:**
- Single Activity 架构
- Jetpack Compose 声明式 UI
- Kotlin 协程处理异步
- Room 数据库
- Koin 依赖注入

**HarmonyOS:**
- UIAbility 架构
- ArkUI 声明式 UI
- async/await 处理异步
- 关系型数据库
- 手动依赖注入

## 开发指南

### 环境要求
- DevEco Studio 4.0+
- HarmonyOS SDK API 10+
- Node.js 16+

### 构建步骤

1. 克隆项目
```bash
git clone <repository-url>
cd seal-Harmony
```

2. 使用 DevEco Studio 打开项目

3. 同步依赖并构建

4. 在模拟器或真机上运行

### 待完成功能

- [ ] yt-dlp 集成 (NAPI 或纯 JS 实现)
- [ ] 数据库存储层
- [ ] 后台下载服务
- [ ] 通知系统
- [ ] 剪贴板监听
- [ ] 文件管理器集成
- [ ] 媒体库扫描
- [ ] Cookie 管理
- [ ] 代理设置
- [ ] 自动更新

## 注意事项

### yt-dlp 集成方案

由于 HarmonyOS 不直接支持 Android NDK，需要考虑以下方案：

1. **NAPI 方案**: 编译 yt-dlp 为 HarmonyOS 兼容的二进制文件
2. **HTTP 下载**: 重写核心下载逻辑，直接使用 HTTP 请求
3. **混合方案**: 部分功能使用 NAPI，部分使用纯 JS

### 权限管理

HarmonyOS 的权限模型与 Android 不同，需要:
- 在 module.json5 中声明权限
- 运行时动态申请敏感权限
- 处理权限被拒绝的情况

### 后台任务

使用 WorkScheduler 替代 Android 的 Service:
- 配置长时任务
- 处理任务调度
- 管理任务生命周期

## 贡献指南

欢迎贡献代码！请遵循以下步骤:

1. Fork 项目
2. 创建特性分支
3. 提交更改
4. 推送到分支
5. 创建 Pull Request

## 许可证

本项目基于 GPL-3.0 许可证开源，与原 Android 版本保持一致。

## 相关链接

- [原 Android 项目](https://github.com/JunkFood02/Seal)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp)
- [HarmonyOS 开发者文档](https://developer.harmonyos.com/)
- [ArkTS 语言参考](https://developer.harmonyos.com/cn/docs/documentation/doc-references-V6/arkts-get-started-0000001765398834-V6)

## 联系方式

- Telegram: [@seal_app](https://t.me/seal_app)
- Matrix: #seal-space:matrix.org

---

**注意**: 本项目目前处于早期开发阶段，部分功能尚未实现。
