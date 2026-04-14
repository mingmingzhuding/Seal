/**
 * 视频信息数据模型
 * 
 * 对应 Android 原生代码: VideoInfo.kt (DownloadUtil.kt 中定义)
 * 
 * 功能说明:
 * - 存储从 URL 获取的视频元数据信息
 * - 用于在下载前展示视频预览信息
 * - 包含下载所需的基本参数
 */

export interface VideoInfo {
  /** 视频唯一标识符 */
  id: string;
  
  /** 视频标题 */
  title: string;
  
  /** 视频描述 */
  description?: string;
  
  /** 上传者名称 */
  uploader?: string;
  
  /** 频道名称 */
  channel?: string;
  
  /** 上传者 ID */
  uploaderId?: string;
  
  /** 视频时长 (秒) */
  duration?: number;
  
  /** 视频缩略图 URL */
  thumbnail: string;
  
  /** 原始视频 URL */
  originalUrl: string;
  
  /** 网页 URL */
  webpageUrl: string;
  
  /** 文件大小 (字节) */
  fileSize?: number;
  
  /** 预估文件大小 (字节) */
  fileSizeApprox?: number;
  
  /** 上传日期 */
  uploadDate?: string;
  
  /** 观看次数 */
  viewCount?: number;
  
  /** 点赞数 */
  likeCount?: number;
  
  /** 可用格式列表 */
  formats?: FormatInfo[];
  
  /** 播放列表索引 (如果是播放列表中的一项) */
  playlistIndex?: number;
  
  /** 播放列表 ID */
  playlistId?: string;
  
  /** 播放列表标题 */
  playlistTitle?: string;
}

/**
 * 视频格式信息
 * 
 * 对应 Android 原生代码: DownloadUtil.kt 中的格式相关类
 */
export interface FormatInfo {
  /** 格式 ID */
  formatId: string;
  
  /** 格式描述 */
  format?: string;
  
  /** 文件扩展名 */
  ext: string;
  
  /** 视频编码 */
  vcodec?: string;
  
  /** 音频编码 */
  acodec?: string;
  
  /** 分辨率 */
  resolution?: string;
  
  /** 视频宽度 */
  width?: number;
  
  /** 视频高度 */
  height?: number;
  
  /** 帧率 */
  fps?: number;
  
  /** 比特率 */
  tbr?: number;
  
  /** 文件大小 */
  filesize?: number;
  
  /** 是否为仅音频 */
  isAudioOnly?: boolean;
}

/**
 * 播放列表结果
 * 
 * 对应 Android 原生代码: PlaylistResult.kt
 */
export interface PlaylistResult {
  /** 类型: "playlist" 或 "video" */
  type: string;
  
  /** 播放列表 ID */
  id?: string;
  
  /** 播放列表标题 */
  title?: string;
  
  /** 播放列表描述 */
  description?: string;
  
  /** 播放列表上传者 */
  uploader?: string;
  
  /** 视频条目列表 */
  entries?: PlaylistEntry[];
  
  /** 视频总数 */
  count?: number;
}

/**
 * 播放列表条目
 */
export interface PlaylistEntry {
  /** 视频 ID */
  id?: string;
  
  /** 视频标题 */
  title?: string;
  
  /** 视频 URL */
  url?: string;
  
  /** 视频时长 */
  duration?: number;
  
  /** 缩略图 URL */
  thumbnail?: string;
}
