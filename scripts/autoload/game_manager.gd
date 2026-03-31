## 游戏管理器
## 全局游戏状态管理和场景切换
extends Node

# 信号定义
signal game_state_changed(state: Enums.GameState)
signal game_time_updated(elapsed: float, remaining: float)
signal awakening_phase_changed(phase: Enums.AwakeningPhase)
signal game_started(demon_type: Enums.DemonType, difficulty: Enums.Difficulty)
signal game_ended(victory: bool, stats: Dictionary)
signal upgrade_triggered()
signal kill_count_updated(count: int)
signal upgrade_completed()

# 当前游戏状态
var current_state: Enums.GameState = Enums.GameState.MAIN_MENU:
	set(value):
		current_state = value
		game_state_changed.emit(value)

# 游戏数据
var selected_demon: Enums.DemonType = Enums.DemonType.ABYSS_LORD
var selected_difficulty: Enums.Difficulty = Enums.Difficulty.NORMAL
var game_elapsed_time: float = 0.0
var game_remaining_time: float = float(Constants.GAME_DURATION_SECONDS)
var current_awakening_phase: Enums.AwakeningPhase = Enums.AwakeningPhase.INITIAL
var kill_count: int = 0
var is_paused: bool = false

# 游戏统计
var game_stats: Dictionary = {
	"kill_count": 0,
	"survival_time": 0.0,
	"demon_level": 1,
	"monsters_spawned": 0,
	"upgrades_taken": 0
}

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if current_state == Enums.GameState.PLAYING and not is_paused:
		_update_game_time(delta)
		_check_awakening_phase()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause_game"):
		_toggle_pause()

## 更新游戏时间
func _update_game_time(delta: float) -> void:
	game_elapsed_time += delta
	game_remaining_time = max(0, Constants.GAME_DURATION_SECONDS - game_elapsed_time)
	game_time_updated.emit(game_elapsed_time, game_remaining_time)

	# 检查游戏是否超时
	if game_remaining_time <= 0:
		end_game(false)

## 检查觉醒阶段
func _check_awakening_phase() -> void:
	var new_phase: Enums.AwakeningPhase
	if game_elapsed_time >= Constants.AWAKENING_FINAL:
		new_phase = Enums.AwakeningPhase.FINAL
	elif game_elapsed_time >= Constants.AWAKENING_THIRD:
		new_phase = Enums.AwakeningPhase.THIRD
	elif game_elapsed_time >= Constants.AWAKENING_SECOND:
		new_phase = Enums.AwakeningPhase.SECOND
	elif game_elapsed_time >= Constants.AWAKENING_FIRST:
		new_phase = Enums.AwakeningPhase.FIRST
	else:
		new_phase = Enums.AwakeningPhase.INITIAL

	if new_phase != current_awakening_phase:
		current_awakening_phase = new_phase
		awakening_phase_changed.emit(new_phase)

## 开始新游戏
func start_game(demon: Enums.DemonType, difficulty: Enums.Difficulty) -> void:
	selected_demon = demon
	selected_difficulty = difficulty
	game_elapsed_time = 0.0
	game_remaining_time = float(Constants.GAME_DURATION_SECONDS)
	current_awakening_phase = Enums.AwakeningPhase.INITIAL
	kill_count = 0
	is_paused = false

	# 重置统计
	game_stats = {
		"kill_count": 0,
		"survival_time": 0.0,
		"demon_level": 1,
		"monsters_spawned": 0,
		"upgrades_taken": 0
	}

	game_started.emit(demon, difficulty)
	change_state(Enums.GameState.PLAYING)
	change_scene(Constants.UI_SCENE_PATH["game_main"])

## 暂停游戏
func pause_game() -> void:
	if current_state == Enums.GameState.PLAYING:
		is_paused = true
		change_state(Enums.GameState.PAUSED)
		_show_pause_menu()

## 继续游戏
func resume_game() -> void:
	is_paused = false
	change_state(Enums.GameState.PLAYING)
	_hide_pause_menu()

## 切换暂停状态
func _toggle_pause() -> void:
	if current_state == Enums.GameState.PLAYING:
		pause_game()
	elif current_state == Enums.GameState.PAUSED:
		resume_game()

## 显示暂停菜单
func _show_pause_menu() -> void:
	get_tree().paused = true
	call_deferred("_do_show_pause_menu")

func _do_show_pause_menu() -> void:
	var scene = get_tree().current_scene
	if scene and scene.has_node("PauseMenu"):
		scene.get_node("PauseMenu").visible = true

## 隐藏暂停菜单
func _hide_pause_menu() -> void:
	get_tree().paused = false
	call_deferred("_do_hide_pause_menu")

func _do_hide_pause_menu() -> void:
	var scene = get_tree().current_scene
	if scene and scene.has_node("PauseMenu"):
		scene.get_node("PauseMenu").visible = false

## 结束游戏
func end_game(victory: bool) -> void:
	game_stats["kill_count"] = kill_count
	game_stats["survival_time"] = game_elapsed_time

	if victory:
		current_state = Enums.GameState.VICTORY
	else:
		current_state = Enums.GameState.DEFEAT

	game_ended.emit(victory, game_stats)

	# 清理旧场景后加载结算界面
	get_tree().change_scene_to_file(Constants.UI_SCENE_PATH["result_screen"])
	# 延迟设置结算数据（等待场景完全加载）
	call_deferred("_apply_result_data", victory)

func _apply_result_data(victory: bool) -> void:
	var scene = get_tree().current_scene
	if scene and scene.has_node("Content"):
		var result: Node = scene.get_node("Content")
		if result.has_method("setup_result"):
			result.setup_result(victory, game_stats)

## 增加击杀数
func add_kill() -> void:
	kill_count += 1
	game_stats["kill_count"] = kill_count
	kill_count_updated.emit(kill_count)

## 触发升级
func trigger_upgrade() -> void:
	if current_state == Enums.GameState.PLAYING:
		is_paused = true
		change_state(Enums.GameState.UPGRADE_SELECTION)
		upgrade_triggered.emit()
		change_scene(Constants.UI_SCENE_PATH["upgrade_selection"])

## 完成升级选择
func complete_upgrade() -> void:
	game_stats["upgrades_taken"] += 1
	is_paused = false
	upgrade_completed.emit()
	change_state(Enums.GameState.PLAYING)
	change_scene(Constants.UI_SCENE_PATH["game_main"])

## 返回主菜单
func return_to_main_menu() -> void:
	current_state = Enums.GameState.MAIN_MENU
	is_paused = false
	game_elapsed_time = 0.0
	game_remaining_time = float(Constants.GAME_DURATION_SECONDS)
	current_awakening_phase = Enums.AwakeningPhase.INITIAL
	kill_count = 0
	game_stats = {
		"kill_count": 0,
		"survival_time": 0.0,
		"demon_level": 1,
		"monsters_spawned": 0,
		"upgrades_taken": 0
	}
	change_scene(Constants.UI_SCENE_PATH["main_menu"])

## 切换游戏状态
func change_state(state: Enums.GameState) -> void:
	current_state = state

## 切换场景
func change_scene(scene_path: String) -> void:
	var tree = get_tree()
	if not tree:
		return

	# 使用 tree.current_scene 获取当前实际场景（Godot 4 内置）
	var old_scene = tree.current_scene

	# 加载新场景（必须在 queue_free 之前，因为 change_scene_to_packed 会更新 tree.current_scene）
	var new_scene: PackedScene = load(scene_path)
	if new_scene:
		tree.change_scene_to_packed(new_scene)

	# 异步清理旧场景
	if old_scene:
		old_scene.queue_free()
		var frames = 0
		while is_instance_valid(old_scene) and frames < 10:
			await tree.process_frame
			frames += 1

## 切换到魔神选择
func go_to_demon_select() -> void:
	change_state(Enums.GameState.DEMON_SELECT)
	change_scene(Constants.UI_SCENE_PATH["demon_select"])

## 切换到难度选择
func go_to_difficulty_select() -> void:
	change_state(Enums.GameState.DIFFICULTY_SELECT)
	change_scene(Constants.UI_SCENE_PATH["difficulty_select"])

## 获取当前难度配置
func get_difficulty_config() -> Dictionary:
	return Constants.DIFFICULTY_CONFIG.get(selected_difficulty, Constants.DIFFICULTY_CONFIG[Enums.Difficulty.NORMAL])

## 获取难度名称
func get_difficulty_name(difficulty: Enums.Difficulty) -> String:
	var config = Constants.DIFFICULTY_CONFIG.get(difficulty)
	if config:
		return config.get("display_name", "普通")
	return "普通"
