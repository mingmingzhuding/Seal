/**
 * 设置页面
 * 
 * 对应 Android 原生代码: SettingsPage.kt 及其子页面
 * 
 * 功能说明:
 * - 显示各种设置选项
 * - 包括下载设置、外观设置、网络设置等
 * - 支持导航到子设置页面
 */

import router from '@ohos.router';
import { APP_INFO } from '../constants/Constants';

@Entry
@Component
struct SettingsPage {
  // 设置项数据
  @State themeMode: string = 'system';
  @State language: string = '跟随系统';
  @State downloadDir: string = '/storage/downloads';
  
  build() {
    Column() {
      // 标题栏
      this.Header()
      
      // 设置列表
      Scroll() {
        Column() {
          // 下载设置分组
          this.SettingsGroup('下载设置', [
            { title: '下载目录', subtitle: this.downloadDir, page: '' },
            { title: '视频格式', subtitle: 'MP4', page: '' },
            { title: '音频格式', subtitle: 'MP3', page: '' },
            { title: '画质选择', subtitle: '最佳', page: '' },
            { title: '嵌入元数据', type: 'switch', value: true },
            { title: '嵌入封面', type: 'switch', value: true },
            { title: '嵌入字幕', type: 'switch', value: false },
          ])
          
          // 外观设置分组
          this.SettingsGroup('外观', [
            { title: '深色模式', subtitle: this.themeMode, page: '' },
            { title: '语言', subtitle: this.language, page: '' },
          ])
          
          // 网络设置分组
          this.SettingsGroup('网络', [
            { title: '代理设置', subtitle: '未配置', page: '' },
            { title: 'Cookie 管理', page: '' },
          ])
          
          // 高级设置分组
          this.SettingsGroup('高级', [
            { title: '命令模板', page: '' },
            { title: '故障排除', page: '' },
          ])
          
          // 关于分组
          this.SettingsGroup('关于', [
            { title: '应用信息', subtitle: `v${APP_INFO.VERSION_NAME}`, page: '' },
            { title: '检查更新', page: '' },
            { title: '致谢', page: '' },
            { title: '开源许可', page: '' },
          ])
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
      
      Text('设置')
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
   * 设置分组
   */
  @Builder
  SettingsGroup(title: string, items: Array<any>) {
    Column() {
      Text(title)
        .fontSize(14)
        .fontColor('#666666')
        .margin({ bottom: 8, top: 16 })
      
      ForEach(items, (item: any) => {
        this.SettingsItem(item)
      })
    }
    .width('100%')
  }
  
  /**
   * 单个设置项
   */
  @Builder
  SettingsItem(item: any) {
    Row() {
      Column() {
        Text(item.title)
          .fontSize(16)
          .fontColor('#000000')
        
        if (item.subtitle) {
          Text(item.subtitle)
            .fontSize(14)
            .fontColor('#666666')
            .margin({ top: 4 })
        }
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)
      
      if (item.type === 'switch') {
        Toggle({ type: ToggleType.Switch, isOn: item.value })
          .selectedColor('#1A73E8')
      } else {
        Image($r('sys.media.ohos_ic_public_arrow_right'))
          .width(20)
          .height(20)
          .fillColor('#999999')
      }
    }
    .width('100%')
    .height(64)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
    .margin({ bottom: 1 })
    .onClick(() => {
      if (item.page) {
        // TODO: 导航到子页面
        console.info(`Navigate to ${item.page}`);
      }
    })
  }
}
