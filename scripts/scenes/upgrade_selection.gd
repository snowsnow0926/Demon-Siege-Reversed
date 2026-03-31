## 升级选择场景控制器
## 处理升级选择界面逻辑
class_name UpgradeSelection
extends Control

# 选项按钮
@onready var btn_option_a: Button = $Content/VBox/OptionGrid/OptionA/btn_option_a
@onready var btn_option_b: Button = $Content/VBox/OptionGrid/OptionB/btn_option_b
@onready var btn_option_c: Button = $Content/VBox/OptionGrid/OptionC/btn_option_c

# 选项标签
@onready var label_option_a: Label = $Content/VBox/OptionGrid/OptionA/Title
@onready var label_option_b: Label = $Content/VBox/OptionGrid/OptionB/Title
@onready var label_option_c: Label = $Content/VBox/OptionGrid/OptionC/Title

# 选项描述
@onready var desc_option_a: Label = $Content/VBox/OptionGrid/OptionA/Desc
@onready var desc_option_b: Label = $Content/VBox/OptionGrid/OptionB/Desc
@onready var desc_option_c: Label = $Content/VBox/OptionGrid/OptionC/Desc

# 游戏管理器引用
var game_manager: Node

# 当前选项数据
var current_options: Array = []

func _ready() -> void:
	game_manager = get_node("/root/GameManager")

	btn_option_a.pressed.connect(_on_option_a_selected)
	btn_option_b.pressed.connect(_on_option_b_selected)
	btn_option_c.pressed.connect(_on_option_c_selected)

	_generate_options()

func _generate_options() -> void:
	var options_pool: Array = [
		{
			"category": "summon_boost",
			"title": "召唤上限+10",
			"desc": "魔物上限 30→40"
		},
		{
			"category": "summon_boost",
			"title": "召唤数量+1",
			"desc": "每次召唤+1只魔物"
		},
		{
			"category": "global_attribute",
			"title": "全魔物血量+5%",
			"desc": "所有魔物血量+5%"
		},
		{
			"category": "global_attribute",
			"title": "全魔物攻击+5%",
			"desc": "所有魔物攻击+5%"
		},
		{
			"category": "global_attribute",
			"title": "全魔物速度+5%",
			"desc": "所有魔物移速+5%"
		},
		{
			"category": "monster_unlock",
			"title": "解锁新魔物",
			"desc": "解锁第二种魔物"
		}
	]

	current_options.clear()
	var shuffled = options_pool.duplicate()
	shuffled.shuffle()

	for i in range(min(3, shuffled.size())):
		current_options.append(shuffled[i])

	_update_option_ui()

func _update_option_ui() -> void:
	if current_options.size() >= 1:
		label_option_a.text = current_options[0]["title"]
		desc_option_a.text = current_options[0]["desc"]

	if current_options.size() >= 2:
		label_option_b.text = current_options[1]["title"]
		desc_option_b.text = current_options[1]["desc"]

	if current_options.size() >= 3:
		label_option_c.text = current_options[2]["title"]
		desc_option_c.text = current_options[2]["desc"]

func _apply_option(option: Dictionary) -> void:
	match option["category"]:
		"summon_boost":
			pass
		"global_attribute":
			pass
		"monster_unlock":
			pass

func _on_option_a_selected() -> void:
	if current_options.size() >= 1:
		_apply_option(current_options[0])
		game_manager.complete_upgrade()

func _on_option_b_selected() -> void:
	if current_options.size() >= 2:
		_apply_option(current_options[1])
		game_manager.complete_upgrade()

func _on_option_c_selected() -> void:
	if current_options.size() >= 3:
		_apply_option(current_options[2])
		game_manager.complete_upgrade()
