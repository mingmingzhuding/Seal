/**
 * 应用设置数据模型
 * 
 * 对应 Android 原生代码: PreferenceUtil.kt 和各种设置页面
 * 
 * 功能说明:
 * - 存储用户偏好设置
 * - 包含下载设置、外观设置、网络设置等
 */

/** 主题模式 */
export enum ThemeMode {
  /** 跟随系统 */
  SYSTEM = 'system',
  
  /** 浅色模式 */
  LIGHT = 'light',
  
  /** 深色模式 */
  DARK = 'dark'
}

/** 语言设置 */
export interface LanguageSetting {
  /** 语言代码 */
  code: string;
  
  /** 语言名称 */
  name: string;
  
  /** 是否系统默认 */
  isSystemDefault?: boolean;
}

/** 下载目录类型 */
export enum DirectoryType {
  /** 视频目录 */
  VIDEO = 'video',
  
  /** 音频目录 */
  AUDIO = 'audio',
  
  /** 自定义命令目录 */
  CUSTOM_COMMAND = 'custom_command',
  
  /** SD 卡 */
  SDCARD = 'sdcard'
}

/** 下载目录配置 */
export interface DownloadDirectory {
  /** 目录类型 */
  type: DirectoryType;
  
  /** 目录路径 */
  path: string;
  
  /** URI (用于 SAFF) */
  uri?: string;
}

/** Cookie 配置文件 */
export interface CookieProfile {
  /** 配置文件 ID */
  id: number;
  
  /** 配置文件名称 */
  name: string;
  
  /** Cookie 内容 */
  cookies: string;
  
  /** 创建时间 */
  createdAt: number;
  
  /** 更新时间 */
  updatedAt: number;
  
  /** 是否启用 */
  isEnabled: boolean;
}

/** 命令模板 */
export interface CommandTemplate {
  /** 模板 ID */
  id: number;
  
  /** 模板名称 */
  name: string;
  
  /** 命令模板内容 */
  template: string;
  
  /** 描述 */
  description?: string;
  
  /** 是否启用 */
  isEnabled: boolean;
  
  /** 创建时间 */
  createdAt: number;
}

/** 快捷选项 */
export interface OptionShortcut {
  /** 选项 ID */
  id: number;
  
  /** 选项名称 */
  name: string;
  
  /** 选项值 */
  value: string;
  
  /** 图标 */
  icon?: string;
  
  /** 排序 */
  order: number;
}

/** 已下载的视频信息 */
export interface DownloadedVideoInfo {
  /** 数据库 ID */
  id: number;
  
  /** 视频 ID */
  videoId: string;
  
  /** 标题 */
  title: string;
  
  /** 上传者 */
  uploader?: string;
  
  /** 时长 */
  duration?: number;
  
  /** 缩略图路径 */
  thumbnailPath?: string;
  
  /** 文件路径 */
  filePaths: string[];
  
  /** 下载时间 */
  downloadedAt: number;
  
  /** 文件大小 */
  fileSize?: number;
  
  /** 网页 URL */
  webpageUrl: string;
}

/** 应用设置主接口 */
export interface AppSettings {
  /** 主题模式 */
  themeMode: ThemeMode;
  
  /** 是否使用动态颜色 */
  useDynamicColor: boolean;
  
  /** 语言设置 */
  language: LanguageSetting;
  
  /** 视频下载目录 */
  videoDownloadDir: string;
  
  /** 音频下载目录 */
  string;
  
  /** 自定义命令目录 */
  commandDownloadDir: string;
  
  /** 默认下载偏好 */
  defaultDownloadPreferences: DownloadPreferences;
  
  /** 当前使用的 Cookie 配置文件 ID */
  activeCookieProfileId?: number;
  
  /** 代理设置 */
  proxy: ProxySettings;
  
  /** 界面设置 */
  interface: InterfaceSettings;
  
  /** 高级设置 */
  advanced: AdvancedSettings;
}

/** 代理设置 */
export interface ProxySettings {
  /** 是否启用代理 */
  enabled: boolean;
  
  /** 代理类型 */
  type: 'http' | 'https' | 'socks4' | 'socks5';
  
  /** 代理主机 */
  host: string;
  
  /** 代理端口 */
  port: number;
  
  /** 用户名 (可选) */
  username?: string;
  
  /** 密码 (可选) */
  password?: string;
}

/** 界面设置 */
export interface InterfaceSettings {
  /** 显示确认对话框 */
  showConfirmDialog: boolean;
  
  /** 显示通知 */
  showNotifications: boolean;
  
  /** 下载完成后打开文件 */
  openFileAfterDownload: boolean;
  
  /** 显示高级选项 */
  showAdvancedOptions: boolean;
  
  /** 网格布局列数 */
  gridColumns: number;
  
  /** 显示缩略图 */
  showThumbnails: boolean;
}

/** 高级设置 */
export interface AdvancedSettings {
  /** yt-dlp 可执行文件路径 */
  ytdlpPath?: string;
  
  /** FFmpeg 可执行文件路径 */
  ffmpegPath?: string;
  
  /** aria2c 可执行文件路径 */
  aria2cPath?: string;
  
  /** 临时目录 */
  tempDir?: string;
  
  /** 日志级别 */
  logLevel: 'error' | 'warning' | 'info' | 'debug';
  
  /** 自动检查更新 */
  autoCheckUpdate: boolean;
  
  /** 自动下载更新 */
  autoDownloadUpdate: boolean;
}

/** 下载偏好设置 (与 DownloadTask.ets 中的保持一致) */
export interface DownloadPreferences {
  /** 是否提取音频 */
  extractAudio: boolean;
  
  /** 音频格式 */
  audioFormat: string;
  
  /** 视频格式 */
  videoFormat: string;
  
  /** 画质选择 */
  quality: string;
  
  /** 嵌入元数据 */
  embedMetadata: boolean;
  
  /** 嵌入封面 */
  embedThumbnail: boolean;
  
  /** 嵌入字幕 */
  embedSubtitle: boolean;
  
  /** 字幕语言 */
  subtitleLanguage: string;
  
  /** 限制文件名 */
  restrictFilenames: boolean;
  
  /** 使用代理 */
  useProxy: boolean;
  
  /** 代理地址 */
  proxyUrl?: string;
  
  /** 强制 IPv4 */
  forceIpv4: boolean;
  
  /** 使用 Cookie */
  useCookies: boolean;
  
  /** 输出模板 */
  outputTemplate: string;
  
  /** 并发下载数 */
  concurrentDownloads: number;
  
  /** 重试次数 */
  retries: number;
}
