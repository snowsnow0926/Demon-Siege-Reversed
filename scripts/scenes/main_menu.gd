## 主菜单场景控制器
## 处理主菜单界面逻辑
class_name MainMenu
extends Control

# 按钮引用
@onready var btn_start: Button = $VBoxContainer/btn_start
@onready var btn_continue: Button = $VBoxContainer/btn_continue
@onready var btn_settings: Button = $VBoxContainer/btn_settings
@onready var btn_quit: Button = $VBoxContainer/btn_quit

func _ready() -> void:
	# 连接按钮信号
	btn_start.pressed.connect(_on_start_pressed)
	btn_continue.pressed.connect(_on_continue_pressed)
	btn_settings.pressed.connect(_on_settings_pressed)
	btn_quit.pressed.connect(_on_quit_pressed)

	# 初始化按钮状态
	_init_button_states()

func _init_button_states() -> void:
	# 继续游戏按钮 - 暂时禁用（存档功能后续开发）
	btn_continue.disabled = true
	btn_continue.modulate = Color(0.5, 0.5, 0.5, 1.0)

	# 设置按钮 - 暂时禁用（设置功能后续开发）
	btn_settings.disabled = true
	btn_settings.modulate = Color(0.5, 0.5, 0.5, 1.0)

## 开始游戏按钮点击
func _on_start_pressed() -> void:
	# 获取游戏管理器单例并调用方法
	get_node("/root/GameManager").go_to_demon_select()

## 继续游戏按钮点击
func _on_continue_pressed() -> void:
	# TODO: 加载存档功能
	pass

## 设置按钮点击
func _on_settings_pressed() -> void:
	# TODO: 设置功能
	pass

## 退出游戏按钮点击
func _on_quit_pressed() -> void:
	# 退出游戏
	get_tree().quit()

## 鼠标悬停效果
func _on_btn_mouse_entered(btn: Button) -> void:
	if not btn.disabled:
		btn.scale = Vector2(1.05, 1.05)

func _on_btn_mouse_exited(btn: Button) -> void:
	btn.scale = Vector2(1.0, 1.0)
