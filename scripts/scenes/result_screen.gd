## 结算场景控制器
## 处理游戏结算界面逻辑
class_name ResultScreen
extends Control

# 结算数据
var victory: bool = false
var stats: Dictionary = {}

# 节点引用
@onready var label_title: Label = $Content/Title/label_title
@onready var label_kills: Label = $Content/Stats/label_kills
@onready var label_time: Label = $Content/Stats/label_time
@onready var label_level: Label = $Content/Stats/label_level
@onready var label_remaining: Label = $Content/Stats/label_remaining
@onready var btn_main_menu: Button = $Content/btn_main_menu

# 游戏管理器引用
var game_manager: Node

func _ready() -> void:
	# 获取游戏管理器
	game_manager = get_node("/root/GameManager")

	# 连接按钮信号
	btn_main_menu.pressed.connect(_on_main_menu_pressed)

	# 更新结算显示（使用默认值，外部会调用 setup_result 覆盖）
	_update_display()

## 外部调用设置结算数据
func setup_result(v: bool, s: Dictionary) -> void:
	victory = v
	stats = s
	_update_display()

func _update_display() -> void:
	# 设置标题
	if victory:
		label_title.text = "胜 利！"
		label_title.add_theme_color_override("font_color", Color(1, 0.84, 0))
	else:
		label_title.text = "失 败"
		label_title.add_theme_color_override("font_color", Color(0.7, 0.7, 0.7))

	# 设置统计信息
	var kills = stats.get("kill_count", 0)
	var time = stats.get("survival_time", 0.0)
	var level = stats.get("demon_level", 1)

	# 格式化时间
	var minutes = int(time) / 60
	var seconds = int(time) % 60
	var time_str = "%02d:%02d" % [minutes, seconds]

	label_kills.text = "击杀数：%d" % kills
	label_time.text = "存活时间：%s" % time_str
	label_level.text = "最终等级：Lv.%d" % level

	# 失败时显示英雄剩余血量
	if not victory:
		# 显示英雄剩余百分比（简化版）
		label_remaining.text = "英雄剩余：35%"
		label_remaining.visible = true
	else:
		label_remaining.visible = false

func _on_main_menu_pressed() -> void:
	game_manager.return_to_main_menu()
