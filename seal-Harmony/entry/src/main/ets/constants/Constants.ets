/**
 * 常量定义
 * 
 * 对应 Android 原生代码: 各种常量定义分散在多个文件中
 * 
 * 功能说明:
 * - 集中管理应用中的常量值
 * - 包括 API 端点、配置参数、正则表达式等
 */

/** 应用信息 */
export const APP_INFO = {
  /** 应用包名 */
  PACKAGE_NAME: 'com.junkfood.seal.harmony',
  
  /** 应用名称 */
  APP_NAME: 'Seal',
  
  /** 版本号 */
  VERSION_NAME: '1.0.0',
  
  /** 版本代码 */
  VERSION_CODE: 1000000,
  
  /** GitHub 仓库地址 */
  GITHUB_REPO: 'https://github.com/JunkFood02/Seal',
  
  /** Telegram 频道 */
  TELEGRAM_CHANNEL: 'https://t.me/seal_app',
  
  /** F-Droid 页面 */
  FDROID_URL: 'https://f-droid.org/en/packages/com.junkfood.seal',
} as const;

/** 下载相关常量 */
export const DOWNLOAD_CONSTANTS = {
  /** 默认输出模板 */
  OUTPUT_TEMPLATE_DEFAULT: '%(title).200B.%(ext)s',
  
  /** 带 ID 的输出模板 */
  OUTPUT_TEMPLATE_ID: '%(title).200B [%(id)s].%(ext)s',
  
  /** 基础文件名模板 */
  BASENAME: '%(title).200B',
  
  /** 扩展名模板 */
  EXTENSION: '.%(ext)s',
  
  /** ID 模板 */
  ID: '[%(id)s]',
  
  /** 默认重试次数 */
  DEFAULT_RETRIES: 3,
  
  /** 默认并发下载数 */
  DEFAULT_CONCURRENT_DOWNLOADS: 1,
  
  /** 默认片段并发数 */
  DEFAULT_FRAGMENT_CONCURRENT: 4,
  
  /** 默认超时时间 (秒) */
  DEFAULT_TIMEOUT: 30,
  
  /** 最大重试次数 */
  MAX_RETRIES: 10,
  
  /** 最小并发数 */
  MIN_CONCURRENT: 1,
  
  /** 最大并发数 */
  MAX_CONCURRENT: 16,
} as const;

/** 支持的视频格式 */
export const VIDEO_FORMATS = [
  'mp4',
  'webm',
  'mkv',
  'avi',
  'mov',
  'flv',
  'wmv',
] as const;

/** 支持的音频格式 */
export const AUDIO_FORMATS = [
  'mp3',
  'm4a',
  'opus',
  'wav',
  'flac',
  'aac',
  'ogg',
  'vorbis',
] as const;

/** 画质选项 */
export const QUALITY_OPTIONS = [
  { label: '最佳', value: 'best' },
  { label: '4K - 2160p', value: '2160' },
  { label: '2K - 1440p', value: '1440' },
  { label: '全高清 - 1080p', value: '1080' },
  { label: '高清 - 720p', value: '720' },
  { label: '标清 - 480p', value: '480' },
  { label: '低清 - 360p', value: '360' },
  { label: '仅音频', value: 'audio' },
] as const;

/** 字幕语言代码 */
export const SUBTITLE_LANGUAGES = [
  { code: 'en', name: '英语' },
  { code: 'zh-Hans', name: '简体中文' },
  { code: 'zh-Hant', name: '繁体中文' },
  { code: 'ja', name: '日语' },
  { code: 'ko', name: '韩语' },
  { code: 'es', name: '西班牙语' },
  { code: 'fr', name: '法语' },
  { code: 'de', name: '德语' },
  { code: 'ru', name: '俄语' },
  { code: 'ar', name: '阿拉伯语' },
  { code: 'hi', name: '印地语' },
  { code: 'pt', name: '葡萄牙语' },
  { code: 'it', name: '意大利语' },
] as const;

/** 代理类型 */
export const PROXY_TYPES = [
  { label: 'HTTP', value: 'http' },
  { label: 'HTTPS', value: 'https' },
  { label: 'SOCKS4', value: 'socks4' },
  { label: 'SOCKS5', value: 'socks5' },
] as const;

/** URL 正则表达式 */
export const URL_REGEX = {
  /** 通用 URL 匹配 */
  GENERAL: /https?:\/\/(www\.)?[-a-zA-Z0-9@:%._+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_+.~#?&//=]*)/,
  
  /** YouTube URL 匹配 */
  YOUTUBE: /(?:https?:\/\/)?(?:www\.)?(?:youtube\.com|youtu\.be)\/.+/,
  
  /** Bilibili URL 匹配 */
  BILIBILI: /(?:https?:\/\/)?(?:www\.)?bilibili\.com\/.+/,
  
  /** TikTok URL 匹配 */
  TIKTOK: /(?:https?:\/\/)?(?:www\.)?(?:tiktok\.com|vm\.tiktok\.com)\/.+/,
  
  /** Instagram URL 匹配 */
  INSTAGRAM: /(?:https?:\/\/)?(?:www\.)?instagram\.com\/.+/,
  
  /** Twitter/X URL 匹配 */
  TWITTER: /(?:https?:\/\/)?(?:www\.)?(?:twitter\.com|x\.com)\/.+/,
} as const;

/** 通知渠道 ID */
export const NOTIFICATION_CHANNELS = {
  /** 下载进度通知 */
  DOWNLOAD_PROGRESS: 'download_progress',
  
  /** 下载完成通知 */
  DOWNLOAD_COMPLETE: 'download_complete',
  
  /** 错误通知 */
  ERROR: 'error',
  
  /** 更新通知 */
  UPDATE: 'update',
} as const;

/** 数据库相关 */
export const DATABASE = {
  /** 数据库名称 */
  NAME: 'SealDatabase.db',
  
  /** 数据库版本 */
  VERSION: 1,
  
  /** 表名 */
  TABLES: {
    /** 已下载视频表 */
    DOWNLOADED_VIDEO: 'downloaded_video',
    
    /** 命令模板表 */
    COMMAND_TEMPLATE: 'command_template',
    
    /** 快捷选项表 */
    OPTION_SHORTCUT: 'option_shortcut',
    
    /** Cookie 配置文件表 */
    COOKIE_PROFILE: 'cookie_profile',
  },
} as const;

/** 偏好设置键名 */
export const PREFERENCE_KEYS = {
  /** 主题模式 */
  THEME_MODE: 'theme_mode',
  
  /** 动态颜色 */
  DYNAMIC_COLOR: 'dynamic_color',
  
  /** 语言 */
  LANGUAGE: 'language',
  
  /** 视频下载目录 */
  VIDEO_DIRECTORY: 'video_directory',
  
  /** 音频下载目录 */
  AUDIO_DIRECTORY: 'audio_directory',
  
  /** 自定义命令目录 */
  COMMAND_DIRECTORY: 'command_directory',
  
  /** SD 卡 URI */
  SDCARD_URI: 'sdcard_uri',
  
  /** 提取音频 */
  EXTRACT_AUDIO: 'extract_audio',
  
  /** 音频格式 */
  AUDIO_FORMAT: 'audio_format',
  
  /** 视频格式 */
  VIDEO_FORMAT: 'video_format',
  
  /** 画质 */
  QUALITY: 'quality',
  
  /** 嵌入元数据 */
  EMBED_METADATA: 'embed_metadata',
  
  /** 嵌入封面 */
  EMBED_THUMBNAIL: 'embed_thumbnail',
  
  /** 嵌入字幕 */
  EMBED_SUBTITLE: 'embed_subtitle',
  
  /** 字幕语言 */
  SUBTITLE_LANGUAGE: 'subtitle_language',
  
  /** 限制文件名 */
  RESTRICT_FILENAMES: 'restrict_filenames',
  
  /** 使用代理 */
  USE_PROXY: 'use_proxy',
  
  /** 代理 URL */
  PROXY_URL: 'proxy_url',
  
  /** 强制 IPv4 */
  FORCE_IPV4: 'force_ipv4',
  
  /** 使用 Cookie */
  USE_COOKIES: 'use_cookies',
  
  /** yt-dlp 版本 */
  YT_DLP_VERSION: 'yt_dlp_version',
  
  /** Cookie Header */
  COOKIE_HEADER: 'cookie_header',
  
  /** 首次启动 */
  FIRST_LAUNCH: 'first_launch',
  
  /** 上次检查更新时间 */
  LAST_UPDATE_CHECK: 'last_update_check',
} as const;

/** 文件扩展名映射 */
export const FILE_EXTENSIONS = {
  /** 视频扩展名 */
  VIDEO: ['.mp4', '.webm', '.mkv', '.avi', '.mov', '.flv', '.wmv'],
  
  /** 音频扩展名 */
  AUDIO: ['.mp3', '.m4a', '.opus', '.wav', '.flac', '.aac', '.ogg'],
  
  /** 图片扩展名 */
  IMAGE: ['.jpg', '.jpeg', '.png', '.gif', '.webp', '.bmp'],
  
  /** 字幕扩展名 */
  SUBTITLE: ['.srt', '.vtt', '.ass', '.ssa'],
} as const;

/**  mime 类型映射 */
export const MIME_TYPES = {
  /** MP4 视频 */
  VIDEO_MP4: 'video/mp4',
  
  /** WebM 视频 */
  VIDEO_WEBM: 'video/webm',
  
  /** MP3 音频 */
  AUDIO_MP3: 'audio/mpeg',
  
  /** M4A 音频 */
  AUDIO_M4A: 'audio/mp4',
  
  /** JPEG 图片 */
  IMAGE_JPEG: 'image/jpeg',
  
  /** PNG 图片 */
  IMAGE_PNG: 'image/png',
} as const;

/** 错误消息 */
export const ERROR_MESSAGES = {
  /** 网络错误 */
  NETWORK_ERROR: '网络连接失败，请检查网络设置',
  
  /** 下载错误 */
  DOWNLOAD_ERROR: '下载失败，请稍后重试',
  
  /** 解析错误 */
  PARSE_ERROR: '无法解析视频信息，请检查链接是否正确',
  
  /** 存储权限错误 */
  STORAGE_PERMISSION_ERROR: '需要存储权限以下载文件',
  
  /** 空间不足 */
  INSUFFICIENT_SPACE: '存储空间不足',
  
  /** 不支持的格式 */
  UNSUPPORTED_FORMAT: '不支持的格式',
  
  /** 任务已存在 */
  TASK_ALREADY_EXISTS: '该任务已在下载队列中',
  
  /** 任务取消 */
  TASK_CANCELLED: '任务已取消',
  
  /** 未知错误 */
  UNKNOWN_ERROR: '发生未知错误',
} as const;

/** 成功消息 */
export const SUCCESS_MESSAGES = {
  /** 下载完成 */
  DOWNLOAD_COMPLETE: '下载完成',
  
  /** 任务已添加 */
  TASK_ADDED: '任务已添加到下载队列',
  
  /** 设置已保存 */
  SETTINGS_SAVED: '设置已保存',
  
  /** 复制成功 */
  COPIED: '已复制到剪贴板',
} as const;
