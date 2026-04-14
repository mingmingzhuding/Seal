/**
 * 关于页面
 * 
 * 对应 Android 原生代码: AboutPage.kt, CreditsPage.kt, SponsorsPage.kt
 * 
 * 功能说明:
 * - 显示应用信息
 * - 检查更新
 * - 致谢和捐赠信息
 */

import router from '@ohos.router';
import { APP_INFO } from '../constants/Constants';

@Entry
@Component
struct AboutPage {
  build() {
    Column() {
      // 标题栏
      this.Header()
      
      Scroll() {
        Column() {
          // 应用图标和名称
          this.AppInfo()
          
          // 功能列表
          this.ActionList()
          
          // 项目链接
          this.ProjectLinks()
          
          // 版权信息
          this.CopyrightInfo()
        }
        .width('100%')
        .padding(16)
      }
      .layoutWeight(1)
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
      
      Text('关于')
        .fontSize(20)
        .fontWeight(FontWeight.Medium)
        .margin({ left: 16 })
      
      Blank()
    }
    .width('100%')
    .height(56)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
  }
  
  /**
   * 应用信息
   */
  @Builder
  AppInfo() {
    Column() {
      // 应用图标 (占位)
      Box() {
        Text('Seal')
          .fontSize(32)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FFFFFF')
      }
      .width(80)
      .height(80)
      .backgroundColor('#1A73E8')
      .borderRadius(16)
      
      Text(APP_INFO.APP_NAME)
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 16 })
      
      Text(`版本 ${APP_INFO.VERSION_NAME}`)
        .fontSize(14)
        .fontColor('#666666')
        .margin({ top: 4 })
    }
    .width('100%')
    .padding(24)
    .backgroundColor('#FFFFFF')
    .borderRadius(12)
    .alignItems(HorizontalAlign.Center)
  }
  
  /**
   * 操作列表
   */
  @Builder
  ActionList() {
    Column() {
      this.ActionItem('检查更新', '当前为最新版本', () => {})
      this.ActionItem('功能特性', '查看 Seal 的主要功能', () => {
        // TODO: 显示功能介绍
      })
      this.ActionItem('致谢', '感谢所有贡献者', () => {
        // TODO: 导航到致谢页面
      })
      this.ActionItem('捐赠支持', '支持项目开发', () => {
        // TODO: 导航到捐赠页面
      })
      this.ActionItem('开源许可', '查看第三方库许可', () => {
        // TODO: 显示开源许可
      })
    }
    .width('100%')
    .margin({ top: 16 })
  }
  
  /**
   * 单个操作项
   */
  @Builder
  ActionItem(title: string, subtitle: string, onClick: () => void) {
    Row() {
      Column() {
        Text(title)
          .fontSize(16)
          .fontColor('#000000')
        
        Text(subtitle)
          .fontSize(14)
          .fontColor('#666666')
          .margin({ top: 4 })
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)
      
      Image($r('sys.media.ohos_ic_public_arrow_right'))
        .width(20)
        .height(20)
        .fillColor('#999999')
    }
    .width('100%')
    .height(64)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
    .margin({ bottom: 1 })
    .onClick(onClick)
  }
  
  /**
   * 项目链接
   */
  @Builder
  ProjectLinks() {
    Column() {
      this.LinkItem('GitHub 仓库', APP_INFO.GITHUB_REPO)
      this.LinkItem('Telegram 频道', APP_INFO.TELEGRAM_CHANNEL)
      this.LinkItem('F-Droid', APP_INFO.FDROID_URL)
    }
    .width('100%')
    .margin({ top: 16 })
  }
  
  /**
   * 链接项
   */
  @Builder
  LinkItem(title: string, url: string) {
    Row() {
      Text(title)
        .fontSize(16)
        .fontColor('#1A73E8')
      
      Blank()
      
      Image($r('sys.media.ohos_ic_public_link'))
        .width(20)
        .height(20)
        .fillColor('#1A73E8')
    }
    .width('100%')
    .height(48)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
    .margin({ bottom: 1 })
    .onClick(() => {
      // TODO: 打开浏览器
      console.info('Open URL:', url);
    })
  }
  
  /**
   * 版权信息
   */
  @Builder
  CopyrightInfo() {
    Column() {
      Text('基于 yt-dlp 构建')
        .fontSize(12)
        .fontColor('#999999')
        .margin({ top: 8 })
      
      Text('© 2024 JunkFood02')
        .fontSize(12)
        .fontColor('#999999')
        .margin({ top: 4 })
      
      Text('采用 GPL-3.0 许可证')
        .fontSize(12)
        .fontColor('#999999')
        .margin({ top: 4 })
    }
    .width('100%')
    .padding(16)
    .alignItems(HorizontalAlign.Center)
  }
}
