/**
 * 下载工具类
 * 
 * 对应 Android 原生代码: DownloadUtil.kt
 * 
 * 功能说明:
 * - 构建 yt-dlp 请求
 * - 获取视频信息
 * - 执行下载任务
 * - 管理 Cookie 和代理设置
 */

import { VideoInfo, PlaylistResult, FormatInfo } from '../model/VideoInfo';
import { DownloadPreferences } from '../model/DownloadTask';
import { DOWNLOAD_CONSTANTS, ERROR_MESSAGES } from '../constants/Constants';

/**
 * 下载工具类
 */
export class DownloadUtil {
  
  /**
   * 从 URL 获取视频信息
   * 
   * 对应 Android: DownloadUtil.fetchVideoInfoFromUrl()
   * 
   * @param url 视频 URL
   * @param preferences 下载偏好设置
   * @returns 视频信息或播放列表信息
   */
  static async fetchVideoInfo(url: string, preferences: DownloadPreferences): Promise<VideoInfo | PlaylistResult> {
    try {
      // 构建请求参数
      const params = this.buildRequestParams(preferences);
      
      // 添加获取信息的特殊参数
      params.push('--dump-single-json');
      params.push('--no-download');
      
      // 如果是播放列表，添加扁平化参数
      if (preferences.downloadPlaylist) {
        params.push('--flat-playlist');
      }
      
      // 调用 yt-dlp 获取信息
      // 注意：在 HarmonyOS 上需要通过 NAPI 或其他方式调用 yt-dlp
      const response = await this.executeYtDlp(url, params);
      
      // 解析返回的 JSON 数据
      const data = JSON.parse(response.stdout);
      
      if (data._type === 'playlist') {
        return data as PlaylistResult;
      } else {
        return data as VideoInfo;
      }
    } catch (error) {
      console.error('Failed to fetch video info:', error);
      throw new Error(ERROR_MESSAGES.PARSE_ERROR);
    }
  }
  
  /**
   * 下载视频
   * 
   * 对应 Android: DownloadUtil.downloadVideo()
   * 
   * @param videoInfo 视频信息
   * @param preferences 下载偏好设置
   * @param onProgress 进度回调函数
   * @returns 下载结果 (文件路径列表)
   */
  static async downloadVideo(
    videoInfo: VideoInfo,
    preferences: DownloadPreferences,
    onProgress?: (progress: number, speed: number, eta: number) => void
  ): Promise<string[]> {
    try {
      // 构建下载参数
      const params = this.buildDownloadParams(videoInfo, preferences);
      
      // 执行下载
      const result = await this.executeYtDlp(videoInfo.webpageUrl, params, onProgress);
      
      // 返回下载的文件路径
      return this.extractFilePaths(result.stdout);
    } catch (error) {
      console.error('Download failed:', error);
      throw new Error(ERROR_MESSAGES.DOWNLOAD_ERROR);
    }
  }
  
  /**
   * 下载播放列表中的指定项
   * 
   * 对应 Android: Downloader.downloadVideoInPlaylistByIndexList()
   * 
   * @param url 播放列表 URL
   * @param indexList 要下载的项索引列表
   * @param preferences 下载偏好设置
   * @param onItemProgress 单项进度回调
   * @param onPlaylistProgress 播放列表整体进度回调
   */
  static async downloadPlaylistItems(
    url: string,
    indexList: number[],
    preferences: DownloadPreferences,
    onItemProgress?: (index: number, progress: number) => void,
    onPlaylistProgress?: (current: number, total: number) => void
  ): Promise<void> {
    const total = indexList.length;
    
    for (let i = 0; i < indexList.length; i++) {
      const index = indexList[i];
      
      // 更新播放列表进度
      onPlaylistProgress?.(i + 1, total);
      
      try {
        // 获取单个视频信息
        const videoInfo = await this.fetchVideoInfoFromPlaylist(url, index, preferences);
        
        // 下载视频
        await this.downloadVideo(videoInfo, preferences, (progress, _, __) => {
          onItemProgress?.(index, progress);
        });
      } catch (error) {
        console.error(`Failed to download item ${index}:`, error);
        // 继续下载下一项
        continue;
      }
    }
  }
  
  /**
   * 从播放列表获取单个视频信息
   * 
   * @param playlistUrl 播放列表 URL
   * @param index 视频索引
   * @param preferences 下载偏好设置
   * @returns 视频信息
   */
  private static async fetchVideoInfoFromPlaylist(
    playlistUrl: string,
    index: number,
    preferences: DownloadPreferences
  ): Promise<VideoInfo> {
    const params = this.buildRequestParams(preferences);
    params.push(`--playlist-items=${index}`);
    params.push('--dump-single-json');
    
    const response = await this.executeYtDlp(playlistUrl, params);
    return JSON.parse(response.stdout) as VideoInfo;
  }
  
  /**
   * 构建请求参数
   * 
   * 对应 Android: DownloadUtil.DownloadPreferences.toYoutubeDLRequest()
   * 
   * @param preferences 下载偏好设置
   * @returns yt-dlp 参数数组
   */
  private static buildRequestParams(preferences: DownloadPreferences): string[] {
    const params: string[] = [];
    
    // 基础参数
    params.push('-o', DOWNLOAD_CONSTANTS.BASENAME);
    params.push('-R', preferences.retries.toString());
    params.push('--socket-timeout', DOWNLOAD_CONSTANTS.DEFAULT_TIMEOUT.toString());
    
    // 音频提取
    if (preferences.extractAudio) {
      params.push('-x');
      params.push('--audio-format', preferences.audioFormat);
    }
    
    // 格式选择
    if (!preferences.extractAudio) {
      params.push('-f', this.formatQualityToFormat(preferences.quality));
    }
    
    // 代理设置
    if (preferences.useProxy && preferences.proxyUrl) {
      params.push('--proxy', preferences.proxyUrl);
    }
    
    // 强制 IPv4
    if (preferences.forceIpv4) {
      params.push('-4');
    }
    
    // Cookie 设置
    if (preferences.useCookies) {
      params.push('--cookies-from-browser', 'chrome');
      // 或使用自定义 cookie 文件
      // params.push('--cookies', cookieFilePath);
    }
    
    // 限制文件名
    if (preferences.restrictFilenames) {
      params.push('--restrict-filenames');
    }
    
    return params;
  }
  
  /**
   * 构建下载参数
   * 
   * @param videoInfo 视频信息
   * @param preferences 下载偏好设置
   * @returns yt-dlp 参数数组
   */
  private static buildDownloadParams(
    videoInfo: VideoInfo,
    preferences: DownloadPreferences
  ): string[] {
    const params = this.buildRequestParams(preferences);
    
    // 输出模板
    params.push('-o', preferences.outputTemplate || DOWNLOAD_CONSTANTS.OUTPUT_TEMPLATE_DEFAULT);
    
    // 嵌入元数据
    if (preferences.embedMetadata) {
      params.push('--embed-metadata');
    }
    
    // 嵌入封面
    if (preferences.embedThumbnail) {
      params.push('--embed-thumbnail');
    }
    
    // 嵌入字幕
    if (preferences.embedSubtitle) {
      params.push('--write-sub');
      params.push('--write-auto-sub');
      params.push('--sub-langs', preferences.subtitleLanguage);
      params.push('--embed-subs');
    }
    
    // 并发下载设置
    params.push('-N', preferences.concurrentDownloads.toString());
    
    // aria2c 设置
    params.push('--external-downloader', 'aria2c');
    params.push('--external-downloader-args', `-x${preferences.concurrentDownloads} -k1M`);
    
    return params;
  }
  
  /**
   * 将画质选项转换为 yt-dlp 格式选择器
   * 
   * @param quality 画质选项值
   * @returns yt-dlp 格式选择字符串
   */
  private static formatQualityToFormat(quality: string): string {
    switch (quality) {
      case 'best':
        return 'bestvideo+bestaudio/best';
      case '2160':
        return 'bestvideo[height<=2160]+bestaudio/best[height<=2160]';
      case '1440':
        return 'bestvideo[height<=1440]+bestaudio/best[height<=1440]';
      case '1080':
        return 'bestvideo[height<=1080]+bestaudio/best[height<=1080]';
      case '720':
        return 'bestvideo[height<=720]+bestaudio/best[height<=720]';
      case '480':
        return 'bestvideo[height<=480]+bestaudio/best[height<=480]';
      case '360':
        return 'bestvideo[height<=360]+bestaudio/best[height<=360]';
      default:
        return 'bestvideo+bestaudio/best';
    }
  }
  
  /**
   * 执行 yt-dlp 命令
   * 
   * 注意：在 HarmonyOS 上，这需要通过 NAPI 调用原生二进制文件
   * 或者使用纯 TypeScript/JavaScript 实现下载逻辑
   * 
   * @param url 目标 URL
   * @param params 参数字典
   * @param onProgress 进度回调
   * @returns 执行结果
   */
  private static async executeYtDlp(
    url: string,
    params: string[],
    onProgress?: (progress: number, speed: number, eta: number) => void
  ): Promise<{ stdout: string; stderr: string; code: number }> {
    // TODO: 实现 yt-dlp 调用
    // 方案 1: 使用 NAPI 调用编译好的 yt-dlp 二进制文件
    // 方案 2: 使用 HTTP 请求直接下载 (需要重写核心逻辑)
    // 方案 3: 使用 Node.js 子进程 (仅适用于预览版)
    
    console.info('Executing yt-dlp with URL:', url);
    console.info('Parameters:', params);
    
    // 这里是占位实现
    return {
      stdout: '{}',
      stderr: '',
      code: 0
    };
  }
  
  /**
   * 从输出中提取文件路径
   * 
   * @param output yt-dlp 输出文本
   * @returns 文件路径列表
   */
  private static extractFilePaths(output: string): string[] {
    // 解析 yt-dlp 输出，提取下载的文件路径
    // 这里需要根据实际输出格式进行解析
    const paths: string[] = [];
    
    // TODO: 实现路径提取逻辑
    return paths;
  }
  
  /**
   * 解析进度行
   * 
   * @param line 进度输出行
   * @returns 解析后的进度信息
   */
  static parseProgressLine(line: string): { progress: number; speed: number; eta: number } | null {
    // 解析 yt-dlp 进度输出
    // 格式示例: [download]  45.2% of  100.00MiB at  500.00KiB/s ETA 01:30
    
    const progressMatch = line.match(/(\d+\.\d+)%/);
    const speedMatch = line.match(/(\d+\.\d+)(KiB|MiB|GiB)\/s/);
    const etaMatch = line.match(/ETA\s+(\d+:\d+)/);
    
    if (progressMatch) {
      return {
        progress: parseFloat(progressMatch[1]),
        speed: speedMatch ? this.parseSpeed(speedMatch[0]) : 0,
        eta: etaMatch ? this.parseEta(etaMatch[1]) : 0
      };
    }
    
    return null;
  }
  
  /**
   * 解析速度字符串
   * 
   * @param speedStr 速度字符串 (如 "500.00KiB/s")
   * @returns 字节/秒
   */
  private static parseSpeed(speedStr: string): number {
    const match = speedStr.match(/(\d+\.\d+)(KiB|MiB|GiB)\/s/);
    if (!match) return 0;
    
    const value = parseFloat(match[1]);
    const unit = match[2];
    
    switch (unit) {
      case 'KiB': return value * 1024;
      case 'MiB': return value * 1024 * 1024;
      case 'GiB': return value * 1024 * 1024 * 1024;
      default: return 0;
    }
  }
  
  /**
   * 解析剩余时间
   * 
   * @param etaStr 时间字符串 (如 "01:30")
   * @returns 秒数
   */
  private static parseEta(etaStr: string): number {
    const parts = etaStr.split(':').map(Number);
    if (parts.length === 2) {
      return parts[0] * 60 + parts[1];
    }
    return 0;
  }
}
