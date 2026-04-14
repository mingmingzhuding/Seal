/**
 * 下载任务数据模型
 * 
 * 对应 Android 原生代码: Downloader.kt 中的 DownloadTaskItem, CustomCommandTask
 * 
 * 功能说明:
 * - 表示单个下载任务的状态和信息
 * - 跟踪下载进度、速度等实时数据
 * - 支持任务控制 (暂停、恢复、取消)
 */

import type { VideoInfo } from '../model/VideoInfo';

/** 下载任务状态枚举 */
export enum TaskState {
  /** 等待中 */
  PENDING = 'pending',
  
  /** 获取信息中 */
  FETCHING_INFO = 'fetching_info',
  
  /** 下载中 */
  DOWNLOADING = 'downloading',
  
  /** 处理中 (合并、转码等) */
  PROCESSING = 'processing',
  
  /** 已完成 */
  COMPLETED = 'completed',
  
  /** 已暂停 */
  PAUSED = 'paused',
  
  /** 失败 */
  FAILED = 'failed',
  
  /** 已取消 */
  CANCELLED = 'cancelled'
}

/**
 * 下载任务项
 * 
 * 对应 Android: Downloader.DownloadTaskItem
 */
export interface DownloadTaskItem {
  /** 任务唯一标识 */
  taskId: string;
  
  /** 视频网页 URL */
  webpageUrl: string;
  
  /** 视频标题 */
  title: string;
  
  /** 上传者 */
  uploader?: string;
  
  /** 视频时长 (秒) */
  duration?: number;
  
  /** 文件大小 (字节) */
  fileSizeApprox?: number;
  
  /** 下载进度 (0-100) */
  progress: number;
  
  /** 进度文本描述 */
  progressText: string;
  
  /** 缩略图 URL */
  thumbnailUrl: string;
  
  /** 播放列表索引 */
  playlistIndex?: number;
  
  /** 当前下载速度 (字节/秒) */
  speed?: number;
  
  /** 剩余时间 (秒) */
  eta?: number;
  
  /** 已下载大小 (字节) */
  downloadedBytes?: number;
  
  /** 总大小 (字节) */
  totalBytes?: number;
  
  /** 任务状态 */
  state: TaskState;
  
  /** 错误信息 (如果有) */
  errorMessage?: string;
  
  /** 创建时间 */
  createdAt: number;
  
  /** 开始时间 */
  startedAt?: number;
  
  /** 完成时间 */
  completedAt?: number;
  
  /** 下载的文件路径 */
  filePaths?: string[];
}

/**
 * 自定义命令任务
 * 
 * 对应 Android: Downloader.CustomCommandTask
 * 用于执行自定义 yt-dlp 命令的任务
 */
export interface CustomCommandTask {
  /** 模板名称 */
  templateName: string;
  
  /** 目标 URL */
  url: string;
  
  /** 输出目录 */
  output: string;
  
  /** 任务状态 */
  state: CustomCommandTaskState;
  
  /** 当前输出行 */
  currentLine: string;
  
  /** 完整输出日志 */
  fullOutput: string;
  
  /** 任务键 (用于唯一标识) */
  taskKey: string;
}

/** 自定义命令任务状态 */
export type CustomCommandTaskState = 
  | { type: 'running'; progress: number }
  | { type: 'completed' }
  | { type: 'error'; errorReport: string }
  | { type: 'cancelled' };

/**
 * 下载偏好设置
 * 
 * 对应 Android: DownloadUtil.DownloadPreferences
 */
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
  
  /** Cookie 配置文件 ID */
  cookieProfileId?: number;
  
  /** 输出模板 */
  outputTemplate: string;
  
  /** 并发下载数 */
  concurrentDownloads: number;
  
  /** 片段并发数 */
  fragmentConcurrent: number;
  
  /** 重试次数 */
  retries: number;
  
  /** 下载播放列表 */
  downloadPlaylist: boolean;
  
  /** 播放列表起始索引 */
  playlistStart?: number;
  
  /** 播放列表结束索引 */
  playlistEnd?: number;
  
  /** 下载归档文件路径 */
  downloadArchive?: string;
}

/**
 * 播放列表下载状态
 * 
 * 对应 Android: Downloader.State.DownloadingPlaylist
 */
export interface PlaylistDownloadState {
  /** 当前下载项索引 */
  currentItem: number;
  
  /** 总项数 */
  itemCount: number;
  
  /** 当前任务 */
  currentTask?: DownloadTaskItem;
}

/**
 * 下载器整体状态
 */
export type DownloaderState = 
  | { type: 'idle' }
  | { type: 'fetching_info' }
  | { type: 'downloading_video'; task: DownloadTaskItem }
  | { type: 'downloading_playlist'; state: PlaylistDownloadState }
  | { type: 'updating' };
