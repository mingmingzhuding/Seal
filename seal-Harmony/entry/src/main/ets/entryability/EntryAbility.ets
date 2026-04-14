/**
 * EntryAbility - 应用入口 Ability
 * 
 * 功能说明:
 * 1. 作为应用的入口点，负责创建和初始化应用窗口
 * 2. 处理应用生命周期事件 (onCreate, onForeground, onBackground, onDestroy)
 * 3. 加载主页面路由配置
 * 
 * 对应 Android 原生代码: MainActivity.kt + App.kt 的部分功能
 */

import UIAbility from '@ohos.app.ability.UIAbility';
import window from '@ohos.window';
import AbilityConstant from '@ohos.app.ability.AbilityConstant';
import Want from '@ohos.app.ability.Want';

export default class EntryAbility extends UIAbility {
  /**
   * Ability 创建时的回调
   * 用于初始化应用级别的数据和资源
   */
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    console.info('EntryAbility onCreate');
    // 初始化全局上下文、配置文件等
    // 对应 Android App.kt 中的 onCreate() 方法
  }

  /**
   * 窗口创建完成后的回调
   * 用于设置窗口属性和加载主页面
   */
  async onWindowStageCreate(windowStage: window.WindowStage): Promise<void> {
    console.info('EntryAbility onWindowStageCreate');

    // 加载主页面
    windowStage.loadContent('pages/Index', (err, data) => {
      if (err.code) {
        console.error('Failed to load content. Cause:', JSON.stringify(err) ?? '');
        return;
      }
      console.info('Content loaded successfully.');
    });
  }

  /**
   * 应用进入前台时的回调
   */
  onForeground(): void {
    console.info('EntryAbility onForeground');
  }

  /**
   * 应用进入后台时的回调
   */
  onBackground(): void {
    console.info('EntryAbility onBackground');
  }

  /**
   * Ability 销毁时的回调
   * 用于释放资源和清理数据
   */
  onDestroy(): void {
    console.info('EntryAbility onDestroy');
  }
}
