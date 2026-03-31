## 游戏常量定义
## 定义游戏中使用的所有常量数值
extends Node

# 游戏时间常量
const GAME_DURATION_SECONDS: int = 600
const MINUTE_IN_SECONDS: int = 60

# 觉醒时间点（秒）
const AWAKENING_FIRST: int = 120
const AWAKENING_SECOND: int = 240
const AWAKENING_THIRD: int = 360
const AWAKENING_FINAL: int = 480

# 难度配置
const DIFFICULTY_CONFIG: Dictionary = {
	0: {  # EASY
		"hero_health": 8000,
		"hero_damage_modifier": 0.8,
		"hero_growth_rate": 0.8,
		"soul_reward_base": 50,
		"first_clear_bonus": 50,
		"display_name": "简单"
	},
	1: {  # NORMAL
		"hero_health": 10000,
		"hero_damage_modifier": 1.0,
		"hero_growth_rate": 1.0,
		"soul_reward_base": 100,
		"first_clear_bonus": 100,
		"display_name": "普通"
	},
	2: {  # HARD
		"hero_health": 15000,
		"hero_damage_modifier": 1.3,
		"hero_growth_rate": 1.2,
		"soul_reward_base": 200,
		"first_clear_bonus": 200,
		"display_name": "困难"
	}
}

# 召唤系统常量
const INITIAL_SPAWN_POINT_LIMIT: int = 100
const INITIAL_SPAWN_RECOVERY_RATE: float = 1.0
const INITIAL_MONSTER_LIMIT: int = 30
const MAX_MONSTER_LIMIT: int = 150
const SPAWN_INTERVAL: float = 1.0

# 魔神等级配置
const DEMON_LEVEL_CONFIG: Dictionary = {
	1: {"exp_required": 0, "spawn_limit": 100, "spawn_recovery": 1.0, "monster_limit": 30},
	2: {"exp_required": 500, "spawn_limit": 110, "spawn_recovery": 1.2, "monster_limit": 40},
	3: {"exp_required": 1500, "spawn_limit": 120, "spawn_recovery": 1.4, "monster_limit": 50},
	4: {"exp_required": 3500, "spawn_limit": 130, "spawn_recovery": 1.6, "monster_limit": 60},
	5: {"exp_required": 6500, "spawn_limit": 140, "spawn_recovery": 1.8, "monster_limit": 70},
	6: {"exp_required": 10500, "spawn_limit": 150, "spawn_recovery": 2.0, "monster_limit": 80},
	7: {"exp_required": 15500, "spawn_limit": 160, "spawn_recovery": 2.2, "monster_limit": 90},
	8: {"exp_required": 22000, "spawn_limit": 170, "spawn_recovery": 2.4, "monster_limit": 100},
	9: {"exp_required": 30000, "spawn_limit": 180, "spawn_recovery": 2.6, "monster_limit": 120},
	10: {"exp_required": 40000, "spawn_limit": 200, "spawn_recovery": 3.0, "monster_limit": 150}
}

# 升级系统常量
const UPGRADE_INTERVAL_BASE: float = 60.0
const UPGRADE_OPTION_COUNT: int = 3
const GLOBAL_ATTRIBUTE_BOOST: float = 0.05
const MONSTER_LIMIT_BOOST: int = 10
const SPAWN_COUNT_BOOST: int = 1
const ELITE_CHANCE_BOOST: float = 0.03

# 能量系统常量
const ENERGY_MAX: int = 10
const ENERGY_CHARGE_TIME: float = 10.0
const ENERGY_CHARGE_RATE: float = 0.1

# 英雄配置常量
const HERO_BASE_ARMOR: int = 150
const HERO_BASE_DAMAGE: int = 80
const HERO_BASE_ATTACK_SPEED: float = 1.0
const HERO_BASE_MOVE_SPEED: float = 150.0
const HERO_ATTACK_RANGE: float = 150.0
const HERO_RANGED_ATTACK_RANGE: float = 400.0

# 魔物基础属性
const MONSTER_BASE_HEALTH: int = 100
const MONSTER_BASE_DAMAGE: int = 10
const MONSTER_BASE_ATTACK_SPEED: float = 1.0
const MONSTER_BASE_MOVE_SPEED: float = 120.0
const MONSTER_ATTACK_RANGE: float = 50.0

# 伤害计算常量
const DAMAGE_REDUCTION_FORMULA: String = "100 / (100 + armor)"

# 稀有度倍率
const RARITY_MULTIPLIERS: Dictionary = {
	0: 1.0,   # COMMON
	1: 1.5,   # ELITE
	2: 1.8,   # EPIC
	3: 2.0    # LEGENDARY
}

# UI常量
const UI_SCENE_PATH: Dictionary = {
	"main_menu": "res://scenes/main_menu.tscn",
	"demon_select": "res://scenes/demon_select.tscn",
	"difficulty_select": "res://scenes/difficulty_select.tscn",
	"game_main": "res://scenes/game_main.tscn",
	"upgrade_selection": "res://scenes/upgrade_selection.tscn",
	"pause_menu": "res://scenes/pause_menu.tscn",
	"result_screen": "res://scenes/result_screen.tscn"
}

# 路径常量
const SCRIPT_PATH: Dictionary = {
	"game_manager": "res://scripts/autoload/game_manager.gd",
	"enums": "res://scripts/core/enums.gd",
	"constants": "res://scripts/core/constants.gd"
}
