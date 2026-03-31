## 暂停菜单场景控制器
## 处理暂停菜单界面逻辑
class_name PauseMenu
extends CanvasLayer

# 按钮引用
@onready var btn_resume: Button = $VBoxContainer/btn_resume
@onready var btn_settings: Button = $VBoxContainer/btn_settings
@onready var btn_main_menu: Button = $VBoxContainer/btn_main_menu

func _ready() -> void:
	$Background.visible = false
	$VBoxContainer.visible = false

	# 连接按钮信号
	btn_resume.pressed.connect(_on_resume_pressed)
	btn_settings.pressed.connect(_on_settings_pressed)
	btn_main_menu.pressed.connect(_on_main_menu_pressed)

	# 设置按钮状态
	btn_settings.disabled = true
	btn_settings.modulate = Color(0.5, 0.5, 0.5, 1.0)

func _on_resume_pressed() -> void:
	get_node("/root/GameManager").resume_game()

func _on_settings_pressed() -> void:
	pass

func _on_main_menu_pressed() -> void:
	get_node("/root/GameManager").return_to_main_menu()
