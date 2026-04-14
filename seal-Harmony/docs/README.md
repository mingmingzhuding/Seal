# Seal 鸿蒙原生应用移植说明

## 项目概述

Seal 是一款基于 yt-dlp 的 Android 视频/音频下载器应用，采用 Material Design 3 设计语言。本项目将其移植为 HarmonyOS 原生应用。

## 原始项目功能特性

### 核心功能
1. **视频/音频下载** - 支持从 yt-dlp 支持的各大视频平台下载内容
2. **元数据嵌入** - 将元数据和视频封面嵌入到提取的音频文件中
3. **批量下载** - 一键下载播放列表中的所有视频
4. **外部下载器** - 使用内置的 aria2c 作为外部下载器
5. **字幕嵌入** - 将字幕嵌入到下载的视频中
6. **自定义命令** - 通过模板执行自定义 yt-dlp 命令
7. **下载管理** - 管理应用内下载和自定义命令模板

### 技术特点
- 纯 Kotlin 编写的 UI 和业务逻辑
- Single Activity 架构，不使用 Fragment
- 仅使用 Composable 目的地
- Material Design 3 风格界面
- 动态颜色主题支持
- 使用 Koin 依赖注入
- Room 数据库持久化
- 协程处理异步任务

## 项目架构

### 主要组件

#### 1. 应用入口 (App.kt)
- Application 类初始化
- Koin 依赖注入配置
- yt-dlp、FFmpeg、Aria2c 初始化
- 下载目录管理
- 通知渠道创建

#### 2. 主活动 (MainActivity.kt)
- Compose UI 设置
- 窗口大小类计算
- 主题配置
- 分享意图处理

#### 3. 下载器 (Downloader.kt)
- 单例模式下载管理器
- 下载状态管理
- 播放列表下载支持
- 进度通知更新
- 错误处理

#### 4. 下载工具 (DownloadUtil.kt)
- yt-dlp 请求构建
- 视频信息获取
- 下载参数配置
- Cookie 管理
- 代理设置

#### 5. 数据库层
- AppDatabase: Room 数据库配置
- VideoInfoDao: 视频信息数据访问
- 数据模型：DownloadedVideoInfo, CommandTemplate, OptionShortcut, CookieProfile

#### 6. UI 页面
- DownloadPageV2: 主下载页面
- VideoListPage: 视频列表页面
- TaskListPage: 任务列表页面
- SettingsPage: 设置页面及其子页面
- NavigationDrawer: 导航抽屉

## 鸿蒙移植策略

### 技术栈映射

| Android 技术 | HarmonyOS 对应技术 |
|-------------|-------------------|
| Kotlin | ArkTS |
| Jetpack Compose | ArkUI |
| Coroutines | async/await |
| Room | relationalStore |
| Koin | 依赖注入手动实现 |
| SharedPreferences | Preferences |
| NotificationManager | notification |
| MediaPlayer/MediaCodec | AVPlayer |

### 目录结构

```
seal-Harmony/
├── docs/                          # 文档
│   └── README.md                  # 详细功能说明和注释
├── entry/                         # 主模块
│   └── src/main/
│       ├── ets/
│       │   ├── pages/            # 页面组件
│       │   │   ├── Index.ets     # 主页
│       │   │   ├── DownloadPage.ets
│       │   │   ├── VideoListPage.ets
│       │   │   ├── TaskListPage.ets
│       │   │   └── SettingsPage.ets
│       │   ├── components/       # 可复用组件
│       │   │   ├── VideoCard.ets
│       │   │   ├── TaskItem.ets
│       │   │   └── PreferenceItem.ets
│       │   ├── model/            # 数据模型
│       │   │   ├── VideoInfo.ets
│       │   │   ├── DownloadTask.ets
│       │   │   └── Settings.ets
│       │   ├── utils/            # 工具类
│       │   │   ├── DownloadUtil.ets
│       │   │   ├── FileUtil.ets
│       │   │   └── PreferenceUtil.ets
│       │   └── constants/        # 常量定义
│       │       └── Constants.ets
│       └── resources/
│           └── base/
│               ├── element/      # 字符串资源
│               ├── media/        # 媒体资源
│               └── profile/      # 配置文件
└── README.md
```

## 核心功能移植说明

### 1. 下载功能
- 使用后台任务 (WorkScheduler) 实现持续下载
- 通过 HTTP 请求直接下载或使用 yt-dlp 命令行工具
- 实现下载进度监听和通知更新

### 2. 数据存储
- 使用关系型数据库存储下载历史
- 使用 Preferences 存储用户设置
- 实现数据备份和恢复功能

### 3. UI 界面
- 使用 ArkUI 声明式开发范式
- 实现 Material Design 风格的组件
- 支持亮色/暗色主题切换
- 响应式布局适配不同屏幕尺寸

### 4. 文件管理
- 使用文件系统 API 管理下载文件
- 实现媒体库扫描功能
- 支持自定义下载目录

## 注意事项

1. **yt-dlp 集成**: 需要考虑如何在 HarmonyOS 上运行 yt-dlp，可能需要：
   - 使用 NAPI 调用原生二进制
   - 或重写核心下载逻辑

2. **权限管理**: HarmonyOS 的权限模型与 Android 不同，需要适配

3. **后台任务**: 使用 WorkScheduler 替代 Android 的 Service

4. **通知系统**: 使用 HarmonyOS 的通知框架

## 开发环境要求

- DevEco Studio 最新版本
- HarmonyOS SDK API 10+
- Node.js (用于构建工具)
