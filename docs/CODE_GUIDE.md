# 魔神逆袭 - 代码说明文档

> **文档版本**：v1.0-code-guide
> **创建日期**：2026-03-31
> **说明**：详细解释每个代码文件、函数的作用和设计思路

---

## 目录

1. [项目结构概览](#1-项目结构概览)
2. [核心文件说明](#2-核心文件说明)
3. [脚本控制器说明](#3-脚本控制器说明)
4. [场景文件说明](#4-场景文件说明)
5. [设计模式说明](#5-设计模式说明)

---

## 1. 项目结构概览

```
d:\GameDev\NEWMOSHEN\
├── project.godot              # Godot项目配置文件
├── icon.svg                   # 项目图标
│
├── scenes/                    # 场景文件夹
│   ├── main_menu.tscn         # 主菜单场景
│   ├── demon_select.tscn      # 魔神选择场景
│   ├── difficulty_select.tscn # 难度选择场景
│   ├── game_main.tscn         # 游戏主场景
│   ├── upgrade_selection.tscn # 升级选择场景
│   ├── pause_menu.tscn        # 暂停菜单场景
│   ├── result_screen.tscn     # 结算场景
│   └── monster.tscn           # 魔物预制体
│
├── scripts/                   # 脚本文件夹
│   ├── autoload/              # 自动加载单例
│   │   └── game_manager.gd   # 游戏管理器
│   ├── core/                  # 核心定义
│   │   ├── enums.gd          # 枚举定义
│   │   └── constants.gd      # 常量定义
│   ├── scenes/                # 场景控制器
│   │   ├── main_menu.gd      # 主菜单控制器
│   │   ├── demon_select.gd   # 魔神选择控制器
│   │   ├── difficulty_select.gd    # 难度选择控制器
│   │   ├── game_main.gd      # 游戏主控制器
│   │   ├── upgrade_selection.gd    # 升级选择控制器
│   │   ├── pause_menu.gd     # 暂停菜单控制器
│   │   ├── result_screen.gd  # 结算控制器
│   │   └── hud.gd            # HUD控制器
│   └── entities/              # 实体类
│       └── monster.gd        # 魔物控制器
│
├── resources/                 # 资源文件夹
│   ├── demons/               # 魔神数据资源
│   ├── monsters/             # 魔物数据资源
│   └── skills/               # 技能数据资源
│
└── assets/                    # 美术资源文件夹
    ├── sprites/              # 精灵图
    ├── audio/                # 音效音乐
    └── fonts/                # 字体
```

---

## 2. 核心文件说明

### 2.1 project.godot

**文件路径**：`project.godot`

**作用**：Godot 引擎的项目配置文件，定义了项目的所有基本设置。

**重要配置说明**：

```ini
config_version=5
```

**为什么需要**：Godot 4.x 使用 config_version=5，这是 Godot 4 的配置文件格式标识符，确保引擎能正确解析配置文件。

---

**配置节说明**：

#### [application] 应用配置
```ini
config/name="魔神逆袭"
run/main_scene="res://scenes/main_menu.tscn"
config/features=PackedStringArray("4.2", "Forward Plus")
```

| 配置项 | 值 | 作用 |
|--------|-----|------|
| config/name | 魔神逆袭 | 窗口标题和项目名称 |
| run/main_scene | res://scenes/main_menu.tscn | 指定游戏启动时加载的第一个场景 |
| config/features | "4.2", "Forward Plus" | 项目支持的 Godot 版本和渲染特性 |

---

#### [autoload] 自动加载单例配置
```ini
[autoload]
GameManager="*res://scripts/autoload/game_manager.gd"
```

**为什么需要自动加载**：
- 自动加载的脚本在整个游戏运行期间始终存在
- 可以作为全局管理器使用
- 方便在不同场景之间共享数据和状态
- GameManager 会被自动加载到游戏根节点

**写法说明**：
- `GameManager` 是单例的节点名称
- `*res://...` 表示加载这个脚本作为自动加载单例

---

#### [display] 显示配置
```ini
[display]
window/size/viewport_width=1280
window/size/viewport_height=720
window/stretch/mode="canvas_items"
```

| 配置项 | 值 | 作用 |
|--------|-----|------|
| viewport_width/height | 1280x720 | 游戏窗口的默认分辨率 |
| window/stretch/mode | canvas_items | 屏幕拉伸模式，保持像素完美 |

---

#### [input] 输入配置
```ini
[input]
pause_game={
    "deadzone": 0.5,
    "events": [Object(InputEventKey,...,"physical_keycode":4194308)]
}
```

**为什么需要定义输入**：
- 将按键映射到逻辑动作名称
- 方便统一管理和修改按键
- 支持游戏手柄等外设
- `physical_keycode:4194308` 是 ESC 键的代码

**deadzone 说明**：
- 手柄摇杆的死区值
- 避免摇杆在中心位置产生误触

---

#### [layer_names] 物理层名称
```ini
[layer_names]
2d_physics/layer_1="魔神"
2d_physics/layer_2="魔物"
2d_physics/layer_3="英雄"
2d_physics/layer_4="投射物"
2d_physics/layer_5="地形"
```

**为什么需要定义层名称**：
- 给物理层起有意义的名字
- 在代码中用名称代替数字编号
- 提高代码可读性

---

### 2.2 scripts/core/enums.gd

**文件路径**：`scripts/core/enums.gd`

**作用**：定义游戏中使用的所有枚举类型

```gdscript
class_name Enums
extends Node
```

**为什么要定义枚举**：
- 提供类型安全的常量
- 让代码更易读
- IDE 可以提供自动完成
- 方便查找和修改

**为什么继承 Node**：
- 枚举不能独立存在，需要依附于类
- 继承 Node 使 Enums 可以被引用

---

**枚举详解**：

#### GameState（游戏状态）
```gdscript
enum GameState {
    MAIN_MENU,        # 主菜单
    DEMON_SELECT,    # 魔神选择
    DIFFICULTY_SELECT, # 难度选择
    PLAYING,         # 游戏中
    UPGRADE_SELECTION, # 升级选择
    PAUSED,          # 暂停
    VICTORY,         # 胜利
    DEFEAT           # 失败
}
```

**为什么需要游戏状态**：
- 控制系统在不同阶段的行为
- 防止在暂停时触发游戏逻辑
- 决定哪些 UI 元素应该显示
- 管理场景切换的流程

**状态流转**：
```
MAIN_MENU → DEMON_SELECT → DIFFICULTY_SELECT → PLAYING
                      ↑                           ↓
                      ← ← ← ← ← ← PAUSED ← ← ← ← ←
                      ↓                           ↓
              RESULT ← ← ← ← ← ← ← ← ← ← ← ← ← ← ←
```

---

#### Difficulty（难度等级）
```gdscript
enum Difficulty {
    EASY,    # 简单
    NORMAL,  # 普通
    HARD     # 困难
}
```

**为什么需要难度枚举**：
- 不同难度影响英雄属性
- 影响游戏平衡
- 便于扩展更多难度

---

#### MonsterType（魔物类型）
```gdscript
enum MonsterType {
    # 初始可选（6种）
    SKELETON_WARRIOR,  # 骷髅战士
    SKELETON_ARCHER,   # 骷髅弓箭手
    CARRION,           # 腐尸
    SPECTER,           # 幽灵
    ZOMBIE,            # 僵尸
    BAT,               # 蝙蝠

    # 局内解锁（14种）
    SKELETON_MAGE,     # 骷髅法师
    # ... 更多类型
}
```

**为什么这样分组**：
- 初始可选魔物是玩家开局就能使用的
- 局内解锁魔物需要通过升级获得
- 便于管理解锁系统

---

### 2.3 scripts/core/constants.gd

**文件路径**：`scripts/core/constants.gd`

**作用**：定义游戏中使用的所有常量数值

```gdscript
class_name Constants
extends Node
```

**为什么需要常量类**：
- 集中管理游戏数值
- 便于平衡调整
- 避免魔法数字（magic number）
- 便于查找和修改

---

**常量详解**：

#### 游戏时间常量
```gdscript
const GAME_DURATION_SECONDS: int = 600  # 10分钟
const MINUTE_IN_SECONDS: int = 60
```

**为什么用秒计算**：
- Godot 的 delta 时间单位是秒
- 便于与帧率无关的计算
- 时间显示时再转换为分:秒格式

---

#### 觉醒时间点
```gdscript
const AWAKENING_FIRST: int = 120    # 2分钟 - 旋风斩
const AWAKENING_SECOND: int = 240   # 4分钟 - 神圣庇护
const AWAKENING_THIRD: int = 360    # 6分钟 - 战争怒吼
const AWAKENING_FINAL: int = 480    # 8分钟 - 圣光制裁
```

**为什么设置这些时间点**：
- 0:00-2:00：玩家熟悉期，降低压力
- 2:00：第一次觉醒，游戏节奏开始加快
- 4:00：第二次觉醒，玩家需要开始策略性召唤
- 6:00：第三次觉醒，进入紧张阶段
- 8:00：最终形态，决战时刻

---

#### 难度配置字典
```gdscript
const DIFFICULTY_CONFIG: Dictionary = {
    Enums.Difficulty.EASY: {
        "hero_health": 8000,
        "hero_damage_modifier": 0.8,
        "hero_growth_rate": 0.8,
        "soul_reward_base": 50,
        "first_clear_bonus": 50,
        "display_name": "简单"
    },
    # ... 其他难度
}
```

**为什么使用字典而不是多个常量**：
- 相关配置集中管理
- 便于扩展新难度
- 代码更简洁
- 避免大量相似常量名

---

#### 召唤系统常量
```gdscript
const INITIAL_SPAWN_POINT_LIMIT: int = 100      # 初始召唤点上限
const INITIAL_SPAWN_RECOVERY_RATE: float = 1.0  # 每秒恢复1点
const INITIAL_MONSTER_LIMIT: int = 30           # 初始魔物上限
const SPAWN_INTERVAL: float = 1.0              # 自动召唤间隔
```

**为什么要限制召唤点**：
- 创造资源管理玩法
- 防止无脑堆叠魔物
- 增加策略性选择

---

### 2.4 scripts/autoload/game_manager.gd

**文件路径**：`scripts/autoload/game_manager.gd`

**作用**：游戏的核心管理器，负责全局状态和场景切换

```gdscript
class_name GameManager
extends Node
```

**为什么需要游戏管理器**：
- 作为全局单例存在
- 管理游戏状态流转
- 存储跨场景数据
- 提供场景切换接口
- 分发游戏事件信号

---

#### 信号定义
```gdscript
signal game_state_changed(state: Enums.GameState)
signal game_time_updated(elapsed: float, remaining: float)
signal awakening_phase_changed(phase: Enums.AwakeningPhase)
signal game_started(demon_type: Enums.DemonType, difficulty: Enums.Difficulty)
signal game_ended(victory: bool, stats: Dictionary)
signal upgrade_triggered()
signal kill_count_updated(count: int)
```

**为什么要用信号（Signal）**：
- 解耦模块，减少直接依赖
- 事件驱动编程
- 便于添加新监听者
- 避免循环引用

**game_state_changed 信号**：
- 当游戏状态改变时发出
- 监听者可以据此更新 UI 或逻辑

**game_time_updated 信号**：
- 每帧更新游戏时间
- UI 可以据此更新时间显示

**upgrade_triggered 信号**：
- 当玩家应该升级时发出
- 触发升级界面显示

---

#### 状态变量
```gdscript
var current_state: Enums.GameState = Enums.GameState.MAIN_MENU:
    set(value):
        current_state = value
        game_state_changed.emit(value)

var selected_demon: Enums.DemonType = Enums.DemonType.ABYSS_LORD
var selected_difficulty: Enums.Difficulty = Enums.Difficulty.NORMAL
var game_elapsed_time: float = 0.0
var game_remaining_time: float = float(Constants.GAME_DURATION_SECONDS)
var is_paused: bool = false
```

**为什么用 setter**：
- current_state 的 setter 会在值改变时自动发出信号
- 确保状态变化时所有监听者都能收到通知

**为什么要存储 selected_demon 和 selected_difficulty**：
- 这些数据需要在多个场景之间传递
- 从魔神选择场景传到游戏主场景

---

#### _process 函数
```gdscript
func _process(delta: float) -> void:
    if current_state == Enums.GameState.PLAYING and not is_paused:
        _update_game_time(delta)
        _check_awakening_phase()
```

**为什么要检查状态和暂停标志**：
- 只在游戏进行中更新时间
- 暂停时不更新时间
- 防止在菜单界面时时间继续流逝

---

#### _update_game_time 函数
```gdscript
func _update_game_time(delta: float) -> void:
    game_elapsed_time += delta
    game_remaining_time = max(0, Constants.GAME_DURATION_SECONDS - game_elapsed_time)
    game_time_updated.emit(game_elapsed_time, game_remaining_time)

    if game_remaining_time <= 0:
        end_game(false)
```

**为什么要计算剩余时间**：
- 实时追踪游戏已进行和剩余时间
- 发出信号让 UI 更新显示
- 时间耗尽时判定失败

**为什么用 max(0, ...)：
- 确保剩余时间不会变成负数
- 避免显示异常

---

#### _check_awakening_phase 函数
```gdscript
func _check_awakening_phase() -> void:
    var new_phase: Enums.AwakeningPhase
    if game_elapsed_time >= Constants.AWAKENING_FINAL:
        new_phase = Enums.AwakeningPhase.FINAL
    elif game_elapsed_time >= Constants.AWAKENING_THIRD:
        new_phase = Enums.AwakeningPhase.THIRD
    # ... 更多条件判断
```

**为什么要按顺序检查**：
- 从最高阈值开始检查
- 避免低阈值被高阈值覆盖
- 符合 if-else 的短路特性

---

#### 场景切换函数
```gdscript
func change_scene(scene_path: String) -> void:
    var tree = get_tree()
    if not tree:
        return

    if current_scene:
        current_scene.queue_free()
        await get_tree().process_frame

    var packed_scene = load(scene_path)
    if packed_scene:
        current_scene = packed_scene.instantiate()
        tree.root.add_child(current_scene)
```

**为什么要 queue_free 而不是直接 free**：
- queue_free 在当前帧结束后释放
- 避免在处理过程中删除节点导致错误

**为什么要 await process_frame**：
- 等待一帧确保删除完成
- 防止场景切换时的闪烁问题

**为什么要添加到 tree.root**：
- 确保场景在根节点下
- 场景可以正确接收输入事件

---

#### start_game 函数
```gdscript
func start_game(demon: Enums.DemonType, difficulty: Enums.Difficulty) -> void:
    selected_demon = demon
    selected_difficulty = difficulty
    # ... 重置游戏状态

    game_started.emit(demon, difficulty)
    change_state(Enums.GameState.PLAYING)
    change_scene(Constants.UI_SCENE_PATH["game_main"])
```

**为什么要先重置状态**：
- 清除上一局游戏的残留数据
- 确保新游戏从干净的状态开始

---

#### end_game 函数
```gdscript
func end_game(victory: bool) -> void:
    game_stats["kill_count"] = kill_count
    game_stats["survival_time"] = game_elapsed_time

    if victory:
        current_state = Enums.GameState.VICTORY
    else:
        current_state = Enums.GameState.DEFEAT

    game_ended.emit(victory, game_stats)

    # 直接添加结算界面而不是切换场景
    var result_path = Constants.UI_SCENE_PATH["result_screen"]
    var packed_scene = load(result_path)
    if packed_scene:
        var result_instance = packed_scene.instantiate()
        result_instance.victory = victory
        result_instance.stats = game_stats
        add_child(result_instance)
```

**为什么不切换场景**：
- 游戏主场景可能有重要数据
- 可以在结算时显示游戏画面
- 用户体验更好

---

## 3. 脚本控制器说明

### 3.1 scripts/scenes/main_menu.gd

**文件路径**：`scripts/scenes/main_menu.gd`

**作用**：控制主菜单界面的交互

```gdscript
class_name MainMenu
extends Control
```

**为什么要继承 Control**：
- 主菜单是一个 UI 界面
- Control 提供了丰富的 UI 组件支持
- 可以直接访问场景中的 UI 节点

---

#### _ready 函数
```gdscript
func _ready() -> void:
    # 连接按钮信号
    btn_start.pressed.connect(_on_start_pressed)
    btn_continue.pressed.connect(_on_continue_pressed)
    btn_settings.pressed.connect(_on_settings_pressed)
    btn_quit.pressed.connect(_on_quit_pressed)

    # 初始化按钮状态
    _init_button_states()
```

**为什么要连接信号**：
- 响应用户的点击操作
- 将点击事件转换为游戏逻辑
- 分离 UI 和逻辑

**为什么用 pressed 而不是其他信号**：
- pressed 是最常用的按钮点击信号
- 已处理重复点击问题

---

#### _init_button_states 函数
```gdscript
func _init_button_states() -> void:
    btn_continue.disabled = true
    btn_continue.modulate = Color(0.5, 0.5, 0.5, 1.0)

    btn_settings.disabled = true
    btn_settings.modulate = Color(0.5, 0.5, 0.5, 1.0)
```

**为什么要禁用某些按钮**：
- 继续游戏需要存档系统支持
- 设置功能尚未实现
- 避免用户点击后不知所措

**为什么要降低透明度**：
- 提供视觉反馈
- 告诉用户这些功能暂不可用

---

#### _on_start_pressed 函数
```gdscript
func _on_start_pressed() -> void:
    GameManager.go_to_demon_select()
```

**为什么调用 GameManager 的方法**：
- 场景切换应该由 GameManager 统一管理
- 确保状态正确更新
- 避免场景之间的耦合

---

#### _on_quit_pressed 函数
```gdscript
func _on_quit_pressed() -> void:
    get_tree().quit()
```

**为什么要用 get_tree().quit()**：
- 正确退出游戏
- 保存必要的清理工作
- 关闭游戏窗口

---

### 3.2 scripts/scenes/game_main.gd

**文件路径**：`scripts/scenes/game_main.gd`

**作用**：控制游戏主场景的核心逻辑

```gdscript
class_name GameMain
extends Node2D
```

**为什么要继承 Node2D**：
- 游戏是 2D 俯视角
- 需要使用 2D 坐标系统
- 支持物理碰撞检测

---

#### 变量声明
```gdscript
# 召唤系统
var spawn_timer: Timer
var current_spawn_interval: float = Constants.SPAWN_INTERVAL
var spawn_point: float = float(Constants.INITIAL_SPAWN_POINT_LIMIT)
var spawn_point_limit: int = Constants.INITIAL_SPAWN_POINT_LIMIT
var spawn_recovery_rate: float = Constants.INITIAL_SPAWN_RECOVERY_RATE

# 魔物管理
var active_monsters: Array = []
var monster_limit: int = Constants.INITIAL_MONSTER_LIMIT

# 魔神属性
var demon_level: int = 1
var demon_experience: int = 0
var demon_experience_needed: int = 100

# 英雄属性
var hero_health: int = 10000
var hero_max_health: int = 10000
var hero_damage: int = Constants.HERO_BASE_DAMAGE
```

**为什么用 float 存储召唤点**：
- 召唤点恢复是按秒计算的
- 避免整数除法丢失精度
- 显示时再转换为整数

---

#### _ready 函数
```gdscript
func _ready() -> void:
    monster_scene = preload("res://scenes/monster.tscn")
    _init_game()

    GameManager.game_time_updated.connect(_on_game_time_updated)
    GameManager.awakening_phase_changed.connect(_on_awakening_phase_changed)
    GameManager.upgrade_triggered.connect(_on_upgrade_triggered)

    spawn_timer = Timer.new()
    spawn_timer.wait_time = 1.0
    spawn_timer.timeout.connect(_on_spawn_timer_timeout)
    add_child(spawn_timer)
    spawn_timer.start()
```

**为什么要 preload 场景**：
- 预加载避免运行时加载延迟
- 减少卡顿
- 只需加载一次

**为什么要连接 GameManager 的信号**：
- 监听游戏时间更新
- 监听觉醒阶段变化
- 监听升级触发

**为什么创建 Timer 而不是拖到场景**：
- 动态创建更灵活
- 可以在代码中控制
- 减少场景文件复杂度

---

#### _process 函数
```gdscript
func _process(delta: float) -> void:
    if GameManager.is_paused:
        return

    _update_spawn_points(delta)
    _update_demon_experience()
    _update_upgrade_timer(delta)

    if hero_attack_cooldown > 0:
        hero_attack_cooldown -= delta

    if hero_attack_cooldown <= 0 and active_monsters.size() > 0:
        _hero_attack()

    _update_hud()
```

**为什么要检查暂停状态**：
- 暂停时不执行任何逻辑
- 节省性能
- 避免逻辑错误

**为什么要每帧都检查冷却**：
- 精确控制攻击间隔
- 确保流畅的攻击动画

---

#### _spawn_monster 函数
```gdscript
func _spawn_monster() -> void:
    if not monster_scene:
        return

    spawn_point -= monster_cost

    var monster = monster_scene.instantiate()
    monster_container.add_child(monster)

    var angle = randf() * TAU
    var distance = randf_range(100, 200)
    var spawn_pos = Vector2(cos(angle), sin(angle)) * distance
    monster.position = demon_sprite.position + spawn_pos

    monster.died.connect(_on_monster_died)
    active_monsters.append(monster)
```

**为什么要随机位置**：
- 避免魔物堆叠在一起
- 更自然的视觉效果
- 分散英雄仇恨

**为什么要连接 died 信号**：
- 监听魔物死亡事件
- 及时清理死亡魔物
- 触发奖励逻辑

**TAU 是什么**：
- TAU = 2 * PI ≈ 6.28
- 完整圆周的弧度值
- randf() * TAU 生成 0 到 2π 的随机角度

---

#### _hero_attack 函数
```gdscript
func _hero_attack() -> void:
    if active_monsters.size() == 0:
        return

    hero_attack_cooldown = 1.0 / hero_attack_speed

    # 找最近的魔物
    var nearest_monster = null
    var nearest_distance = INF

    for monster in active_monsters:
        var distance = monster.position.distance_to(hero_sprite.position)
        if distance < nearest_distance:
            nearest_distance = distance
            nearest_monster = monster

    if nearest_monster and nearest_distance < Constants.HERO_ATTACK_RANGE:
        nearest_monster.take_damage(hero_damage)
```

**为什么要找最近的魔物**：
- 实现自动攻击最近目标
- 符合大多数玩家的预期
- 便于玩家控制战局

**为什么要用 INF 初始化距离**：
- 确保第一个魔物一定更近
- 简化比较逻辑

---

### 3.3 scripts/entities/monster.gd

**文件路径**：`scripts/entities/monster.gd`

**作用**：控制单个魔物的行为

```gdscript
class_name Monster
extends CharacterBody2D
```

**为什么要继承 CharacterBody2D**：
- CharacterBody2D 支持物理移动
- 提供了 move_and_slide() 方法
- 适合需要碰撞和移动的实体

---

#### 信号定义
```gdscript
signal died
```

**为什么需要 died 信号**：
- 通知其他系统魔物死亡
- 便于 GameMain 清理数据
- 解耦死亡逻辑

---

#### _physics_process 函数
```gdscript
func _physics_process(delta: float) -> void:
    if attack_cooldown > 0:
        attack_cooldown -= delta

    if not target or not is_instance_valid(target):
        target = _find_nearest_target()

    if target and is_instance_valid(target):
        var direction = (target.global_position - global_position).normalized()
        velocity = direction * monster_move_speed * move_speed_multiplier
        move_and_slide()

        var distance = global_position.distance_to(target.global_position)
        if distance < Constants.MONSTER_ATTACK_RANGE and attack_cooldown <= 0:
            _attack()
```

**为什么要用 _physics_process 而不是 _process**：
- 物理对象应该在物理帧更新
- 确保物理模拟的一致性
- 配合 move_and_slide() 使用

**为什么要检查 is_instance_valid**：
- 确保目标还存在
- 避免访问已删除的对象
- 防止崩溃

**normalized() 的作用**：
- 将向量转换为单位向量
- 确保移动速度一致
- 避免距离影响速度

---

#### take_damage 函数
```gdscript
func take_damage(damage: int) -> void:
    var actual_damage = int(float(damage) * damage_multiplier)
    monster_health -= actual_damage

    health_bar.visible = true
    health_bar.value = monster_health

    if monster_health <= 0:
        die()
```

**为什么要用 damage_multiplier**：
- 支持全局伤害加成
- 便于实现各种 buff 效果
- 解耦伤害计算

---

#### _attack 函数
```gdscript
func _attack() -> void:
    if target and is_instance_valid(target):
        attack_cooldown = 1.0 / (monster_attack_speed * attack_speed_multiplier)

        var hero = target as CharacterBody2D
        if hero and hero.has_method("take_damage_from_monster"):
            hero.take_damage_from_monster(int(float(monster_damage) * damage_multiplier))
```

**为什么用 has_method 检查**：
- 确保目标有这个方法
- 避免运行时错误
- 支持不同类型的目标

---

## 4. 场景文件说明

### 4.1 场景文件格式

Godot 场景文件 (.tscn) 是文本格式的场景描述文件：

```ini
[gd_scene load_steps=3 format=3 uid="uid://..."]
```

| 属性 | 说明 |
|------|------|
| gd_scene | 场景文件标识 |
| load_steps | 加载步骤数量（资源引用数+1） |
| format | 场景格式版本（Godot 4.x = 3） |
| uid | 场景的唯一标识符 |

---

### 4.2 节点层级结构

```
MainMenu (Control)
├── ColorRect (背景)
└── VBoxContainer (按钮容器)
    ├── Label (标题)
    ├── Control (间距)
    ├── Button (开始游戏)
    ├── Button (继续游戏)
    ├── Button (游戏设置)
    └── Button (退出游戏)
```

**为什么用 VBoxContainer**：
- 自动垂直排列子节点
- 处理间距和对齐
- 响应大小变化

---

### 4.3 锚点和偏移

```ini
[node name="VBoxContainer" type="VBoxContainer"]
layout_mode = 1
anchors_preset = 8
anchor_left = 0.5
anchor_top = 0.5
anchor_right = 0.5
anchor_bottom = 0.5
offset_left = -100.0
offset_top = -120.0
offset_right = 100.0
offset_bottom = 120.0
grow_horizontal = 2
grow_vertical = 2
```

**anchors_preset = 8**：
- 居中对齐预设
- 设置锚点到中心点

**offset 值**：
- 相对于锚点的像素偏移
- 负值向左/上偏移
- 正值向右/下偏移

**grow_horizontal/vertical = 2**：
- 允许向两侧扩展
- 保持居中时调整大小

---

## 5. 设计模式说明

### 5.1 单例模式

**GameManager** 使用单例模式：

```gdscript
# project.godot
[autoload]
GameManager="*res://scripts/autoload/game_manager.gd"
```

**优点**：
- 全局唯一实例
- 便于跨场景通信
- 集中管理状态

---

### 5.2 MVC 模式

场景结构遵循 MVC 模式：

| 组件 | 示例 | 职责 |
|------|------|------|
| Model | Constants, Enums | 数据和业务逻辑 |
| View | .tscn 场景文件 | UI 表现层 |
| Controller | *_controller.gd | 逻辑控制 |

---

### 5.3 事件驱动模式

使用信号进行事件通信：

```gdscript
# 发出信号
game_state_changed.emit(state)

# 监听信号
GameManager.game_state_changed.connect(_on_state_changed)
```

**优点**：
- 解耦组件
- 便于扩展
- 提高可维护性

---

### 5.4 对象池模式（预留）

魔物使用对象池的思想：

```gdscript
var active_monsters: Array = []

func _spawn_monster() -> void:
    var monster = monster_scene.instantiate()
    active_monsters.append(monster)

func _on_monster_died(monster: Node) -> void:
    active_monsters.erase(monster)
    monster.queue_free()
```

**优点**：
- 避免频繁创建销毁对象
- 减少内存分配开销
- 提高性能

---

## 附录：代码注释规范

### 函数注释格式
```gdscript
## 函数功能描述
## @param param_name: 参数说明
## @return: 返回值说明
func my_function(param_name: int) -> int:
    pass
```

### 行内注释
```gdscript
var health = 100  # 最大生命值
```

---

## 更新日志

| 版本 | 日期 | 更新内容 |
|------|------|---------|
| v1.0 | 2026-03-31 | 初始版本创建 |

---

*文档版本：v1.0-code-guide*
*创建日期：2026-03-31*
*最后更新：2026-03-31*
*说明：本文档详细解释了魔神逆袭项目的基础框架代码，帮助理解每个文件的作用和设计思路。*
