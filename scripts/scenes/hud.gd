## 游戏HUD控制器
## 处理游戏界面的信息显示
class_name HUD
extends Control

# 魔神信息
@onready var label_demon_level: Label = $LeftPanel/VBoxDemon/label_level
@onready var progress_experience: ProgressBar = $LeftPanel/VBoxDemon/progress_exp
@onready var label_exp_text: Label = $LeftPanel/VBoxDemon/label_exp_text
@onready var label_spawn_point: Label = $LeftPanel/VBoxDemon/label_spawn_point
@onready var label_spawn_rate: Label = $LeftPanel/VBoxDemon/label_spawn_rate
@onready var label_monster_count: Label = $LeftPanel/VBoxDemon/label_monster_count

# 英雄信息
@onready var label_hero_health: Label = $RightPanel/VBoxHero/label_health
@onready var progress_hero_health: ProgressBar = $RightPanel/VBoxHero/progress_health

# 顶部信息
@onready var label_time: Label = $TopBar/HBoxContainer/label_time
@onready var label_title: Label = $TopBar/HBoxContainer/label_title
@onready var label_kills: Label = $TopBar/HBoxContainer/label_kills

# 游戏管理器引用
var game_manager: Node

# 当前击杀数
var _kill_count: int = 0

func _ready() -> void:
	game_manager = get_node("/root/GameManager")
	game_manager.kill_count_updated.connect(_on_kill_count_updated)
	_update_display()

func _on_kill_count_updated(count: int) -> void:
	_kill_count = count
	label_kills.text = "击杀: %d" % count

func update_display(
	demon_level: int,
	exp_current: int,
	exp_needed: int,
	spawn_point: int,
	spawn_limit: int,
	monster_count: int,
	monster_limit: int,
	hero_health: int,
	hero_max_health: int,
	remaining_time: float
) -> void:
	label_demon_level.text = "Lv.%d" % demon_level

	if exp_needed > 0:
		var exp_percent = float(exp_current) / float(exp_needed) * 100.0
		progress_experience.value = exp_percent
		label_exp_text.text = "经验 %d/%d" % [exp_current, exp_needed]
	else:
		progress_experience.value = 100.0
		label_exp_text.text = "经验 MAX"

	label_spawn_point.text = "召唤点: %d/%d" % [spawn_point, spawn_limit]
	label_spawn_rate.text = "[+1/s]"
	label_monster_count.text = "魔物: %d/%d" % [monster_count, monster_limit]

	progress_hero_health.max_value = hero_max_health
	progress_hero_health.value = hero_health
	label_hero_health.text = "%d/%d" % [hero_health, hero_max_health]

	# 倒计时
	var total_seconds = int(remaining_time)
	var minutes = int(total_seconds / 60.0)
	var seconds = total_seconds % 60
	label_time.text = "%02d:%02d" % [minutes, seconds]

func _update_display() -> void:
	label_demon_level.text = "Lv.1"
	progress_experience.value = 0
	label_exp_text.text = "经验 0/100"
	label_spawn_point.text = "召唤点: 100/100"
	label_spawn_rate.text = "[+1/s]"
	label_monster_count.text = "魔物: 0/30"
	label_hero_health.text = "10000/10000"
	progress_hero_health.max_value = 10000
	progress_hero_health.value = 10000
	label_time.text = "10:00"
	label_title.text = "魔神逆袭"
	label_kills.text = "击杀: 0"
