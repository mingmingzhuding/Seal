/**
 * 视频列表页面
 * 
 * 对应 Android 原生代码: VideoListPage.kt
 * 
 * 功能说明:
 * - 显示已下载的视频列表
 * - 支持搜索、筛选、排序
 * - 支持打开、分享、删除操作
 */

import router from '@ohos.router';
import { DownloadedVideoInfo } from '../model/Settings';

@Entry
@Component
struct VideoListPage {
  @State videoList: DownloadedVideoInfo[] = [];
  @State searchText: string = '';
  @State sortBy: string = 'date'; // date, name, size
  
  build() {
    Column() {
      // 标题栏
      this.Header()
      
      // 搜索栏
      this.SearchBar()
      
      // 视频列表
      if (this.videoList.length > 0) {
        List() {
          ForEach(this.videoList, (video: DownloadedVideoInfo) => {
            ListItem() {
              this.VideoListItem(video)
            }
          })
        }
        .width('100%')
        .layoutWeight(1)
      } else {
        // 空状态
        this.EmptyState()
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
  
  /**
   * 标题栏
   */
  @Builder
  Header() {
    Row() {
      Button() {
        Image($r('sys.media.ohos_ic_public_back'))
          .width(24)
          .height(24)
      }
      .type(ButtonType.Circle)
      .onClick(() => {
        router.back();
      })
      
      Text('下载列表')
        .fontSize(20)
        .fontWeight(FontWeight.Medium)
        .margin({ left: 16 })
      
      Blank()
      
      // 排序按钮
      Button() {
        Image($r('sys.media.ohos_ic_public_sort'))
          .width(24)
          .height(24)
      }
      .type(ButtonType.Circle)
    }
    .width('100%')
    .height(56)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
  }
  
  /**
   * 搜索栏
   */
  @Builder
  SearchBar() {
    Row() {
      Image($r('sys.media.ohos_ic_public_search'))
        .width(20)
        .height(20)
        .fillColor('#999999')
        .margin({ right: 8 })
      
      TextInput({ placeholder: '搜索视频...', text: this.searchText })
        .onChange((value: string) => {
          this.searchText = value;
        })
        .layoutWeight(1)
        .height(40)
        .backgroundColor('#F5F5F5')
        .borderRadius(20)
        .padding({ left: 12, right: 12 })
    }
    .width('100%')
    .height(56)
    .padding({ left: 16, right: 16 })
    .alignItems(VerticalAlign.Center)
  }
  
  /**
   * 视频列表项
   */
  @Builder
  VideoListItem(video: DownloadedVideoInfo) {
    Row() {
      // 缩略图
      Image(video.thumbnailPath || '')
        .width(80)
        .height(60)
        .objectFit(ImageFit.Cover)
        .borderRadius(4)
        .backgroundColor('#E0E0E0')
      
      // 视频信息
      Column() {
        Text(video.title)
          .fontSize(16)
          .fontColor('#000000')
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        
        Row() {
          if (video.uploader) {
            Text(video.uploader)
              .fontSize(13)
              .fontColor('#666666')
          }
          
          if (video.duration) {
            Text(this.formatDuration(video.duration))
              .fontSize(13)
              .fontColor('#666666')
              .margin({ left: 8 })
          }
        }
        .margin({ top: 4 })
        
        Text(this.formatFileSize(video.fileSize || 0))
          .fontSize(12)
          .fontColor('#999999')
          .margin({ top: 4 })
      }
      .margin({ left: 12 })
      .layoutWeight(1)
      
      // 更多操作按钮
      Button() {
        Image($r('sys.media.ohos_ic_public_more'))
          .width(20)
          .height(20)
          .fillColor('#666666')
      }
      .type(ButtonType.Circle)
      .backgroundColor('transparent')
    }
    .width('100%')
    .height(80)
    .padding(12)
    .backgroundColor('#FFFFFF')
    .margin({ bottom: 1 })
  }
  
  /**
   * 空状态
   */
  @Builder
  EmptyState() {
    Column() {
      Image($r('sys.media.ohos_ic_public_file'))
        .width(80)
        .height(80)
        .fillColor('#CCCCCC')
        .margin({ bottom: 16 })
      
      Text('暂无下载')
        .fontSize(16)
        .fontColor('#999999')
      
      Text('下载的视频将显示在这里')
        .fontSize(14)
        .fontColor('#CCCCCC')
        .margin({ top: 8 })
    }
    .width('100%')
    .layoutWeight(1)
    .justifyContent(FlexAlign.Center)
  }
  
  /**
   * 格式化时长
   */
  formatDuration(seconds: number): string {
    const minutes = Math.floor(seconds / 60);
    const secs = seconds % 60;
    return `${minutes}:${secs.toString().padStart(2, '0')}`;
  }
  
  /**
   * 格式化文件大小
   */
  formatFileSize(bytes: number): string {
    if (bytes < 1024) {
      return `${bytes} B`;
    } else if (bytes < 1024 * 1024) {
      return `${(bytes / 1024).toFixed(1)} KB`;
    } else if (bytes < 1024 * 1024 * 1024) {
      return `${(bytes / (1024 * 1024)).toFixed(1)} MB`;
    } else {
      return `${(bytes / (1024 * 1024 * 1024)).toFixed(2)} GB`;
    }
  }
}
