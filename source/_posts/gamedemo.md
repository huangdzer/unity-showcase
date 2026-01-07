---
title: 太空射击游戏 - 完整项目展示
date: 2023-11-01
categories: [Unity, 完整项目]
tags: [射击游戏, 3D, WebGL, AI]
project_info:
  type: 完整游戏
  unity_version: 2021.3.18f1
  development_time: 3个月
  github: https://github.com/huangdzer/space-shooter
  play_online: true
---

## 🎯 项目概述
一款基于Unity开发的3D太空射击游戏，包含敌机AI、关卡系统和粒子特效...

## 🕹️ 在线试玩

### 完整游戏体验
<!-- 自适应容器：保持16:9宽高比 -->
<div class="unity-container" style="position:relative;padding-bottom:56.25%;height:0;overflow:hidden;margin:2rem 0;border-radius:12px;box-shadow:0 10px 30px rgba(0,0,0,0.2);">
    <iframe 
        src="/webgl/space-shooter/index.html"
        style="position:absolute;top:0;left:0;width:100%;height:100%;border:none;"
        scrolling="no"
        allow="autoplay; fullscreen; gamepad"
        title="太空射击游戏WebGL版本">
    </iframe>
</div>

*提示：首次加载可能需要30秒，建议使用Chrome/Edge浏览器*

## 🔧 技术实现

### 1. 敌机AI系统
```csharp
// 有限状态机实现
public enum EnemyState { Patrol, Chase, Attack, Evade }
public class EnemyAI : MonoBehaviour
{
    private EnemyState currentState;
    
    void Update()
    {
        switch(currentState)
        {
            case EnemyState.Patrol:
                PatrolBehavior();
                break;
            case EnemyState.Chase:
                ChasePlayer();
                break;
            // ... 其他状态
        }
    }
}