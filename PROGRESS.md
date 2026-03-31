# 魔神逆袭 - 项目开发记录

> **游戏名称**：Demon Siege: Reversed（魔神逆袭）
> **文档版本**：v1.0
> **创建日期**：2026-04-01
> **项目状态**：Alpha版本已完成

---

## 项目概述

**魔神逆袭** 是一款类吸血鬼幸存者玩法的逆向塔防游戏。在游戏中，玩家扮演上古魔神，对抗前来讨伐的圣殿骑士及其麾下的英雄们。通过召唤魔物、升级技能，在10分钟内击败英雄Boss即可获得胜利。

### 核心玩法

```
玩家（魔神） → 召唤魔物 → 击败英雄Boss → 胜利
                    ↑
              升级技能/强化魔物
```

---

## 版本历程

| 版本 | 日期 | 内容 |
|------|------|------|
| v0.1-alpha | 2026-03-31 | Alpha版本完成，核心玩法可玩 |
| v1.0 | 2026-04-01 | 项目初始化，文档整理 |

---

## Alpha版本完成清单

### 场景开发（已完成 ✅）

| 编号 | 场景 | 状态 | 完成日期 |
|------|------|------|----------|
| S00 | 项目基础框架 | ✅ | 2026-03-31 |
| S01 | 主菜单场景 | ✅ | 2026-03-31 |
| S02 | 魔神选择场景 | ✅ | 2026-03-31 |
| S03 | 难度选择场景 | ✅ | 2026-03-31 |
| S04 | 游戏主场景 | ✅ | 2026-03-31 |
| S05 | 升级选择场景 | ✅ | 2026-03-31 |
| S06 | 暂停菜单场景 | ✅ | 2026-03-31 |
| S07 | 结算场景 | ✅ | 2026-03-31 |
| S08 | Alpha整合 | ✅ | 2026-04-01 |

### 核心系统（已实现 ✅）

- [x] 魔神选择系统（4种魔神）
- [x] 难度选择系统（普通/困难/噩梦）
- [x] 魔物召唤系统
- [x] 魔物AI移动与攻击
- [x] 英雄Boss系统（圣殿骑士）
- [x] 英雄AI反击与技能释放
- [x] 觉醒阶段系统（3阶段觉醒）
- [x] 升级三选一机制
- [x] 魔神技能系统
- [x] 暂停/继续功能
- [x] 胜利/失败结算

---

## 项目文件结构

```
NEWMOSHEN/
├── docs/                           # 项目文档
│   ├── ARCHITECTURE.md            # 架构设计
│   ├── ART_MUSIC_REQUIREMENTS.md  # 美术音乐需求
│   ├── BALANCE_SHEET.md           # 平衡数值表
│   ├── BOSS_SYSTEM.md              # Boss系统设计
│   ├── CODE_GUIDE.md              # 代码规范
│   ├── DEMON_DESIGN.md            # 魔神设计
│   ├── DEVELOPMENT_PLAN.md        # 开发计划
│   ├── DEV_LOG.md                 # 开发日志
│   ├── EVOLUTION_SYSTEM.md         # 进化系统
│   ├── GDD.md                     # 游戏设计文档
│   ├── MONSTER_DESIGN.md          # 魔物设计
│   ├── SKILL_DESIGN.md            # 技能设计
│   └── UPGRADE_SYSTEM.md          # 升级系统
├── scenes/                         # 场景文件
│   ├── main_menu.tscn             # 主菜单
│   ├── demon_select.tscn          # 魔神选择
│   ├── difficulty_select.tscn     # 难度选择
│   ├── game_main.tscn             # 游戏主场景
│   ├── upgrade_selection.tscn     # 升级选择
│   ├── pause_menu.tscn            # 暂停菜单
│   ├── result_screen.tscn         # 结算场景
│   └── monster.tscn               # 魔物场景
├── scripts/                        # 脚本文件
│   ├── autoload/
│   │   └── game_manager.gd       # 游戏管理器
│   ├── core/
│   │   ├── constants.gd          # 常量定义
│   │   └── enums.gd              # 枚举定义
│   ├── entities/
│   │   └── monster.gd            # 魔物实体
│   └── scenes/
│       ├── main_menu.gd
│       ├── demon_select.gd
│       ├── difficulty_select.gd
│       ├── game_main.gd
│       ├── upgrade_selection.gd
│       ├── pause_menu.gd
│       ├── result_screen.gd
│       └── hud.gd
├── icon.svg                        # 项目图标
└── project.godot                  # Godot项目配置
```

---

## 技术栈

| 类别 | 技术 |
|------|------|
| 游戏引擎 | Godot 4.x |
| 编程语言 | GDScript |
| 版本控制 | Git |
| 项目托管 | GitHub |

---

## 下一步计划

### Beta版本目标（M6-M12）

1. **M6-M7**: 魔物美术资源（20种魔物精灵图+动画）
2. **M8**: 魔神完整立绘与动画
3. **M9**: 全部魔物完成
4. **M10**: UI与特效系统完善
5. **M11**: 音频系统（音效+音乐）
6. **M12**: Beta版本发布

---

## 里程碑进度

| 里程碑 | 状态 | 达成日期 |
|--------|------|----------|
| M0: 项目启动 | ✅ | 2026-03-31 |
| M1-M4: 核心系统 | ✅ | 2026-03-31 |
| **M5: Alpha版本** | ✅ | 2026-04-01 |
| M6-M11: 内容制作 | ⏳ | - |
| M12: Beta版本 | ⏳ | - |
| M13-M16: 测试优化 | ⏳ | - |
| M17-M20: 发布 | ⏳ | - |

---

## 贡献指南

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建 Pull Request

---

## 许可证

本项目仅供学习交流使用。

---

*本文档最后更新：2026-04-01*
