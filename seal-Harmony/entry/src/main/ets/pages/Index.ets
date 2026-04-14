/**
 * 主页面 - 应用首页
 * 
 * 对应 Android 原生代码: DownloadPageV2.kt
 * 
 * 功能说明:
 * - 显示 URL 输入框
 * - 粘贴链接按钮
 * - 下载配置选项
 * - 开始下载按钮
 */

import router from '@ohos.router';
import { DownloadUtil } from '../utils/DownloadUtil';
import { VideoInfo } from '../model/VideoInfo';
import { DownloadPreferences, TaskState } from '../model/DownloadTask';
import { APP_INFO } from '../constants/Constants';

@Entry
@Component
struct Index {
  @State urlInput: string = '';
  @State isLoading: boolean = false;
  @State videoInfo: VideoInfo | null = null;
  @State showConfigDialog: boolean = false;
  
  // 下载偏好设置
  @StorageLink('extractAudio') extractAudio: boolean = false;
  @StorageLink('quality') quality: string = 'best';
  @StorageLink('embedMetadata') embedMetadata: boolean = true;
  @StorageLink('embedThumbnail') embedThumbnail: boolean = true;
  
  build() {
    Column() {
      // 顶部标题栏
      this.Header()
      
      // 主要内容区域
      Scroll() {
        Column() {
          // URL 输入区域
          this.UrlInputSection()
          
          // 视频预览卡片 (获取到信息后显示)
          if (this.videoInfo) {
            this.VideoPreviewCard()
          }
          
          // 快速操作按钮
          this.QuickActions()
          
          // 最近下载列表
          this.RecentDownloads()
        }
        .width('100%')
        .padding(16)
      }
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
  }
  
  /**
   * 顶部标题栏
   */
  @Builder
  Header() {
    Row() {
      Text(APP_INFO.APP_NAME)
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor('#1A73E8')
      
      Blank()
      
      // 设置按钮
      Button() {
        Image($r('sys.media.ohos_ic_public_settings'))
          .width(24)
          .height(24)
      }
      .type(ButtonType.Circle)
      .onClick(() => {
        router.pushUrl({ url: 'pages/SettingsPage' });
      })
      
      // 任务列表按钮
      Button() {
        Image($r('sys.media.ohos_ic_public_list'))
          .width(24)
          .height(24)
      }
      .type(ButtonType.Circle)
      .margin({ left: 12 })
      .onClick(() => {
        router.pushUrl({ url: 'pages/TaskListPage' });
      })
    }
    .width('100%')
    .height(56)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
    .shadow({ radius: 2, color: '#10000000', offsetY: 1 })
  }
  
  /**
   * URL 输入区域
   */
  @Builder
  UrlInputSection() {
    Column() {
      Text('粘贴或输入视频链接')
        .fontSize(14)
        .fontColor('#666666')
        .margin({ bottom: 8 })
      
      Row() {
        TextInput({ placeholder: 'https://...' })
          .onChange((value: string) => {
            this.urlInput = value;
          })
          .layoutWeight(1)
          .height(48)
          .backgroundColor('#F5F5F5')
          .borderRadius(8)
          .padding({ left: 12, right: 12 })
        
        // 粘贴按钮
        Button('粘贴')
          .onClick(async () => {
            // TODO: 从剪贴板读取 URL
            console.info('Paste button clicked');
          })
          .margin({ left: 8 })
      }
      
      // 开始按钮
      Button('获取视频信息')
        .width('100%')
        .height(48)
        .margin({ top: 16 })
        .enabled(!this.isLoading && this.urlInput.length > 0)
        .onClick(async () => {
          await this.fetchVideoInfo();
        })
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#FFFFFF')
    .borderRadius(12)
    .margin({ top: 16 })
  }
  
  /**
   * 视频预览卡片
   */
  @Builder
  VideoPreviewCard() {
    if (this.videoInfo) {
      Column() {
        // 缩略图
        Image(this.videoInfo.thumbnail)
          .width('100%')
          .height(200)
          .objectFit(ImageFit.Cover)
          .borderRadius(8)
        
        // 视频信息
        Column() {
          Text(this.videoInfo.title)
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .maxLines(2)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .margin({ top: 12 })
          
          if (this.videoInfo.uploader) {
            Text(this.videoInfo.uploader)
              .fontSize(14)
              .fontColor('#666666')
              .margin({ top: 4 })
          }
          
          Row() {
            if (this.videoInfo.duration) {
              Text(this.formatDuration(this.videoInfo.duration))
                .fontSize(12)
                .fontColor('#999999')
            }
            
            Blank()
            
            // 下载按钮
            Button('下载')
              .onClick(() => {
                this.showConfigDialog = true;
              })
          }
          .width('100%')
          .margin({ top: 12 })
        }
      }
      .width('100%')
      .padding(12)
      .backgroundColor('#FFFFFF')
      .borderRadius(12)
      .margin({ top: 16 })
    }
  }
  
  /**
   * 快速操作按钮
   */
  @Builder
  QuickActions() {
    Row() {
      ForEach(['从剪贴板导入', '扫描 QR 码', '浏览热门'], (item: string) => {
        Button(item)
          .type(ButtonType.Normal)
          .plainStyle({ backgroundColor: '#F5F5F5' })
          .margin({ right: 8, top: 16 })
      })
    }
    .width('100%')
    .flexWrap(FlexWrap.Wrap)
  }
  
  /**
   * 最近下载列表
   */
  @Builder
  RecentDownloads() {
    Column() {
      Text('最近下载')
        .fontSize(18)
        .fontWeight(FontWeight.Medium)
        .margin({ top: 24, bottom: 12 })
      
      // TODO: 显示最近下载的视频列表
      Text('暂无下载记录')
        .fontSize(14)
        .fontColor('#999999')
        .width('100%')
        .textAlign(TextAlign.Center)
        .padding(24)
    }
    .width('100%')
  }
  
  /**
   * 获取视频信息
   */
  async fetchVideoInfo(): Promise<void> {
    this.isLoading = true;
    
    try {
      const preferences: DownloadPreferences = {
        extractAudio: this.extractAudio,
        audioFormat: 'mp3',
        videoFormat: 'mp4',
        quality: this.quality,
        embedMetadata: this.embedMetadata,
        embedThumbnail: this.embedThumbnail,
        embedSubtitle: false,
        subtitleLanguage: 'zh-Hans',
        restrictFilenames: false,
        useProxy: false,
        forceIpv4: false,
        useCookies: false,
        outputTemplate: '%(title).200B.%(ext)s',
        concurrentDownloads: 4,
        retries: 3,
      };
      
      const info = await DownloadUtil.fetchVideoInfo(this.urlInput, preferences);
      
      if ('type' in info && info.type === 'playlist') {
        // 播放列表，跳转到播放列表选择页面
        router.pushUrl({
          url: 'pages/PlaylistSelectionPage',
          params: { playlistInfo: info }
        });
      } else {
        this.videoInfo = info as VideoInfo;
      }
    } catch (error) {
      console.error('Failed to fetch video info:', error);
      // TODO: 显示错误提示
    } finally {
      this.isLoading = false;
    }
  }
  
  /**
   * 格式化时长
   */
  formatDuration(seconds: number): string {
    const hours = Math.floor(seconds / 3600);
    const minutes = Math.floor((seconds % 3600) / 60);
    const secs = seconds % 60;
    
    if (hours > 0) {
      return `${hours}:${minutes.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`;
    } else {
      return `${minutes}:${secs.toString().padStart(2, '0')}`;
    }
  }
}
