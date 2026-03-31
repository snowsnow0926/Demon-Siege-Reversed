## 难度选择场景控制器
## 处理难度选择界面逻辑
class_name DifficultySelect
extends Control

# 按钮引用
@onready var btn_back: Button = $Header/btn_back
@onready var btn_easy: Button = $Content/DifficultyGrid/btn_easy
@onready var btn_normal: Button = $Content/DifficultyGrid/btn_normal
@onready var btn_hard: Button = $Content/DifficultyGrid/btn_hard

# 获取游戏管理器
var game_manager: Node

func _ready() -> void:
	# 获取游戏管理器单例
	game_manager = get_node("/root/GameManager")

	# 连接按钮信号
	btn_back.pressed.connect(_on_back_pressed)
	btn_easy.pressed.connect(_on_easy_pressed)
	btn_normal.pressed.connect(_on_normal_pressed)
	btn_hard.pressed.connect(_on_hard_pressed)

## 返回按钮点击
func _on_back_pressed() -> void:
	game_manager.go_to_demon_select()

## 简单难度选择
func _on_easy_pressed() -> void:
	game_manager.start_game(game_manager.selected_demon, Enums.Difficulty.EASY)

## 普通难度选择
func _on_normal_pressed() -> void:
	game_manager.start_game(game_manager.selected_demon, Enums.Difficulty.NORMAL)

## 困难难度选择
func _on_hard_pressed() -> void:
	game_manager.start_game(game_manager.selected_demon, Enums.Difficulty.HARD)
