/**
 * 任务列表页面
 * 
 * 对应 Android 原生代码: TaskListPage.kt
 * 
 * 功能说明:
 * - 显示当前下载任务列表
 * - 支持暂停、恢复、取消操作
 * - 显示下载进度和速度
 */

import router from '@ohos.router';
import { DownloadTaskItem, TaskState } from '../model/DownloadTask';

@Entry
@Component
struct TaskListPage {
  @State taskList: DownloadTaskItem[] = [];
  @State activeTab: string = 'downloading'; // downloading, completed
  
  build() {
    Column() {
      // 标题栏
      this.Header()
      
      // 标签页切换
      this.TabBar()
      
      // 任务列表
      if (this.taskList.length > 0) {
        List() {
          ForEach(this.taskList, (task: DownloadTaskItem) => {
            ListItem() {
              this.TaskListItem(task)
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
      
      Text('下载任务')
        .fontSize(20)
        .fontWeight(FontWeight.Medium)
        .margin({ left: 16 })
      
      Blank()
      
      // 全部开始按钮
      if (this.activeTab === 'downloading' && this.hasPausedTasks()) {
        Button('全部开始')
          .fontSize(14)
          .onClick(() => {
            this.resumeAll();
          })
      }
    }
    .width('100%')
    .height(56)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
  }
  
  /**
   * 标签页切换
   */
  @Builder
  TabBar() {
    Row() {
      Button('下载中')
        .plainStyle({ 
          backgroundColor: this.activeTab === 'downloading' ? '#1A73E8' : 'transparent',
          color: this.activeTab === 'downloading' ? '#FFFFFF' : '#666666'
        })
        .onClick(() => {
          this.activeTab = 'downloading';
        })
      
      Button('已完成')
        .plainStyle({ 
          backgroundColor: this.activeTab === 'completed' ? '#1A73E8' : 'transparent',
          color: this.activeTab === 'completed' ? '#FFFFFF' : '#666666'
        })
        .onClick(() => {
          this.activeTab = 'completed';
        })
    }
    .width('100%')
    .height(48)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
    .justifyContent(FlexAlign.Start)
  }
  
  /**
   * 任务列表项
   */
  @Builder
  TaskListItem(task: DownloadTaskItem) {
    Column() {
      Row() {
        // 缩略图
        Image(task.thumbnailUrl)
          .width(60)
          .height(45)
          .objectFit(ImageFit.Cover)
          .borderRadius(4)
          .backgroundColor('#E0E0E0')
        
        // 任务信息
        Column() {
          Text(task.title)
            .fontSize(15)
            .fontColor('#000000')
            .maxLines(2)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
          
          // 进度条
          if (task.state === TaskState.DOWNLOADING || task.state === TaskState.PROCESSING) {
            Progress({ value: task.progress, total: 100 })
              .width('100%')
              .height(4)
              .margin({ top: 8 })
              .color('#1A73E8')
            
            Row() {
              Text(`${task.progress.toFixed(1)}%`)
                .fontSize(12)
                .fontColor('#666666')
              
              if (task.speed) {
                Text(this.formatSpeed(task.speed))
                  .fontSize(12)
                  .fontColor('#666666')
                  .margin({ left: 12 })
              }
              
              if (task.eta) {
                Text(`剩余 ${this.formatEta(task.eta)}`)
                  .fontSize(12)
                  .fontColor('#666666')
                  .margin({ left: 12 })
              }
              
              Blank()
              
              // 操作按钮
              if (task.state === TaskState.DOWNLOADING) {
                Button() {
                  Image($r('sys.media.ohos_ic_public_pause'))
                    .width(16)
                    .height(16)
                }
                .type(ButtonType.Circle)
                .backgroundColor('transparent')
              } else if (task.state === TaskState.PAUSED) {
                Button() {
                  Image($r('sys.media.ohos_ic_public_play'))
                    .width(16)
                    .height(16)
                }
                .type(ButtonType.Circle)
                .backgroundColor('transparent')
              }
              
              Button() {
                Image($r('sys.media.ohos_ic_public_close'))
                  .width(16)
                  .height(16)
              }
              .type(ButtonType.Circle)
              .backgroundColor('transparent')
              .margin({ left: 8 })
            }
            .width('100%')
            .margin({ top: 4 })
          } else if (task.state === TaskState.COMPLETED) {
            Row() {
              Text('已完成')
                .fontSize(12)
                .fontColor('#4CAF50')
              
              Blank()
              
              Button('打开')
                .fontSize(12)
                .onClick(() => {
                  this.openFile(task);
                })
            }
            .width('100%')
            .margin({ top: 8 })
          } else if (task.state === TaskState.FAILED) {
            Text(task.errorMessage || '下载失败')
              .fontSize(12)
              .fontColor('#F44336')
              .margin({ top: 4 })
            
            Button('重试')
              .fontSize(12)
              .margin({ top: 4 })
              .onClick(() => {
                this.retryTask(task);
              })
          }
        }
        .margin({ left: 12 })
        .layoutWeight(1)
      }
      .width('100%')
    }
    .width('100%')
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
      Image($r('sys.media.ohos_ic_public_download'))
        .width(80)
        .height(80)
        .fillColor('#CCCCCC')
        .margin({ bottom: 16 })
      
      Text(this.activeTab === 'downloading' ? '暂无下载任务' : '暂无已完成任务')
        .fontSize(16)
        .fontColor('#999999')
    }
    .width('100%')
    .layoutWeight(1)
    .justifyContent(FlexAlign.Center)
  }
  
  /**
   * 检查是否有暂停的任务
   */
  hasPausedTasks(): boolean {
    return this.taskList.some(task => task.state === TaskState.PAUSED);
  }
  
  /**
   * 全部恢复下载
   */
  resumeAll(): void {
    console.info('Resume all tasks');
  }
  
  /**
   * 打开文件
   */
  openFile(task: DownloadTaskItem): void {
    console.info('Open file:', task.filePaths);
  }
  
  /**
   * 重试任务
   */
  retryTask(task: DownloadTaskItem): void {
    console.info('Retry task:', task.taskId);
  }
  
  /**
   * 格式化速度
   */
  formatSpeed(bytesPerSecond: number): string {
    if (bytesPerSecond < 1024) {
      return `${bytesPerSecond.toFixed(0)} B/s`;
    } else if (bytesPerSecond < 1024 * 1024) {
      return `${(bytesPerSecond / 1024).toFixed(1)} KB/s`;
    } else {
      return `${(bytesPerSecond / (1024 * 1024)).toFixed(1)} MB/s`;
    }
  }
  
  /**
   * 格式化剩余时间
   */
  formatEta(seconds: number): string {
    if (seconds < 60) {
      return `${seconds}秒`;
    } else if (seconds < 3600) {
      const minutes = Math.floor(seconds / 60);
      return `${minutes}分`;
    } else {
      const hours = Math.floor(seconds / 3600);
      const minutes = Math.floor((seconds % 3600) / 60);
      return `${hours}时${minutes}分`;
    }
  }
}
