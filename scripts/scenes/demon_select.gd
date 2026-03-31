## 魔神选择场景控制器
## 处理魔神选择界面逻辑
class_name DemonSelect
extends Control

# 按钮引用
@onready var btn_back: Button = $Header/btn_back
@onready var btn_select: Button = $Content/DemonCard/btn_select

# 魔神信息引用
@onready var label_name: Label = $Content/DemonCard/Panel/VBoxInfo/label_name
@onready var label_type: Label = $Content/DemonCard/Panel/VBoxInfo/label_type
@onready var label_passive1: Label = $Content/DemonCard/Panel/VBoxInfo/label_passive1
@onready var label_passive2: Label = $Content/DemonCard/Panel/VBoxInfo/label_passive2

# 获取游戏管理器
var game_manager: Node

func _ready() -> void:
	# 获取游戏管理器单例
	game_manager = get_node("/root/GameManager")

	# 连接按钮信号
	btn_back.pressed.connect(_on_back_pressed)
	btn_select.pressed.connect(_on_select_pressed)

	# 初始化魔神信息
	_init_demon_info()

func _init_demon_info() -> void:
	# 显示深渊领主信息
	label_name.text = "深 渊 领 主"
	label_type.text = "类型：万金油"
	label_passive1.text = "被动1：全魔物伤害+10%"
	label_passive2.text = "被动2：每30秒召唤1只额外魔物"

## 返回按钮点击
func _on_back_pressed() -> void:
	game_manager.return_to_main_menu()

## 选择魔神按钮点击
func _on_select_pressed() -> void:
	# 设置选择的魔神
	game_manager.selected_demon = Enums.DemonType.ABYSS_LORD
	# 切换到难度选择场景
	game_manager.go_to_difficulty_select()
