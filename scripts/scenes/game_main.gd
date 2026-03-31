## 游戏主场景控制器
## 处理游戏主场景的核心逻辑
class_name GameMain
extends Node2D

# 节点引用 - 游戏世界层
@onready var world: Node2D = $World
@onready var hero_sprite: CharacterBody2D = $World/Hero
@onready var monster_container: Node2D = $World/MonsterContainer

# 节点引用 - UI层
@onready var hud: Control = $UI/HUD

# 游戏管理器引用
var game_manager: Node

# 召唤系统
var spawn_timer: Timer
var current_spawn_interval: float = Constants.SPAWN_INTERVAL
var spawn_point: float = float(Constants.INITIAL_SPAWN_POINT_LIMIT)
var spawn_point_limit: int = Constants.INITIAL_SPAWN_POINT_LIMIT
var spawn_recovery_rate: float = Constants.INITIAL_SPAWN_RECOVERY_RATE

# 魔物管理
var active_monsters: Array = []
var monster_limit: int = Constants.INITIAL_MONSTER_LIMIT
var monster_cost: int = 1

# 魔神属性
var demon_level: int = 1
var demon_experience: int = 0
var demon_experience_needed: int = 100

# 英雄属性
var hero_health: int = 10000
var hero_max_health: int = 10000
var hero_damage: int = Constants.HERO_BASE_DAMAGE
var hero_attack_speed: float = Constants.HERO_BASE_ATTACK_SPEED
var hero_attack_cooldown: float = 0.0
var hero_armor: int = Constants.HERO_BASE_ARMOR

# 升级系统
var upgrade_timer: float = 0.0
var is_upgrading: bool = false

# 预制体
var monster_scene: PackedScene

func _ready() -> void:
	game_manager = get_node("/root/GameManager")

	monster_scene = preload("res://scenes/monster.tscn")

	_init_game()

	game_manager.game_time_updated.connect(_on_game_time_updated)
	game_manager.awakening_phase_changed.connect(_on_awakening_phase_changed)
	game_manager.upgrade_triggered.connect(_on_upgrade_triggered)
	game_manager.upgrade_completed.connect(_on_upgrade_completed)

	spawn_timer = Timer.new()
	spawn_timer.wait_time = 1.0
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	add_child(spawn_timer)
	spawn_timer.start()

func _init_game() -> void:
	var config = game_manager.get_difficulty_config()
	hero_max_health = config.get("hero_health", 10000)
	hero_health = hero_max_health

	demon_level = 1
	demon_experience = 0
	demon_experience_needed = Constants.DEMON_LEVEL_CONFIG[1]["exp_required"]

	spawn_point = float(Constants.INITIAL_SPAWN_POINT_LIMIT)
	monster_limit = Constants.INITIAL_MONSTER_LIMIT

	upgrade_timer = 0.0
	is_upgrading = false
	_debug_frame_count = 0

var _debug_frame_count: int = 0

func _process(delta: float) -> void:
	if game_manager.is_paused:
		return

	if is_upgrading:
		return

	_update_spawn_points(delta)
	_update_demon_experience()

	if hero_attack_cooldown > 0:
		hero_attack_cooldown -= delta

	if hero_attack_cooldown <= 0 and active_monsters.size() > 0:
		_hero_attack()

	_update_hud()

func _update_spawn_points(delta: float) -> void:
	spawn_point = min(spawn_point + spawn_recovery_rate * delta, float(spawn_point_limit))

	if spawn_point >= monster_cost and active_monsters.size() < monster_limit:
		_spawn_monster()

func _spawn_monster() -> void:
	if not monster_scene:
		return

	spawn_point -= monster_cost

	var monster = monster_scene.instantiate()
	monster_container.add_child(monster)

	var angle = randf() * TAU
	var distance = randf_range(100, 200)
	var spawn_pos = Vector2(cos(angle), sin(angle)) * distance
	monster.position = hero_sprite.position + spawn_pos

	monster.died.connect(_on_monster_died)

	active_monsters.append(monster)

	game_manager.game_stats["monsters_spawned"] += 1

func _update_demon_experience() -> void:
	if demon_experience > demon_experience_needed and demon_level < 10:
		_level_up()

func _level_up() -> void:
	demon_level += 1

	var config = Constants.DEMON_LEVEL_CONFIG.get(demon_level, Constants.DEMON_LEVEL_CONFIG[10])

	demon_experience_needed = config.get("exp_required", 99999)
	spawn_point_limit = config.get("spawn_limit", 200)
	spawn_recovery_rate = config.get("spawn_recovery", 3.0)
	monster_limit = config.get("monster_limit", 150)

	upgrade_timer = 0.0
	is_upgrading = true
	game_manager.trigger_upgrade()

func _on_spawn_timer_timeout() -> void:
	pass

func _hero_attack() -> void:
	if active_monsters.size() == 0:
		return

	hero_attack_cooldown = 1.0 / hero_attack_speed

	var nearest_monster = null
	var nearest_distance = INF

	for monster in active_monsters:
		if not is_instance_valid(monster):
			continue
		var distance = monster.position.distance_to(hero_sprite.position)
		if distance < nearest_distance:
			nearest_distance = distance
			nearest_monster = monster

	if nearest_monster and is_instance_valid(nearest_monster) and nearest_distance < Constants.HERO_ATTACK_RANGE:
		nearest_monster.take_damage(hero_damage)

func _on_monster_died(monster: Node2D) -> void:
	active_monsters.erase(monster)
	game_manager.add_kill()
	demon_experience += 5

func _on_game_time_updated(_elapsed: float, _remaining: float) -> void:
	pass

func _on_awakening_phase_changed(phase: Enums.AwakeningPhase) -> void:
	match phase:
		Enums.AwakeningPhase.INITIAL:
			pass
		Enums.AwakeningPhase.FIRST:
			hero_damage = int(float(Constants.HERO_BASE_DAMAGE) * 1.3)
		Enums.AwakeningPhase.SECOND:
			pass
		Enums.AwakeningPhase.THIRD:
			hero_damage = int(float(Constants.HERO_BASE_DAMAGE) * 1.5)
		Enums.AwakeningPhase.FINAL:
			hero_damage = int(float(Constants.HERO_BASE_DAMAGE) * 1.8)

func _on_upgrade_triggered() -> void:
	is_upgrading = true

func _on_upgrade_completed() -> void:
	is_upgrading = false
	upgrade_timer = 0.0

func _update_hud() -> void:
	if hud:
		hud.update_display(
			demon_level,
			demon_experience,
			demon_experience_needed,
			int(spawn_point),
			spawn_point_limit,
			active_monsters.size(),
			monster_limit,
			hero_health,
			hero_max_health,
			game_manager.game_remaining_time
		)

func take_damage_from_monster(damage: int) -> void:
	var actual_damage = int(float(damage) * 100.0 / (100.0 + float(hero_armor)))
	hero_health = max(0, hero_health - actual_damage)

	if hero_health <= 0:
		game_manager.end_game(true)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause_game"):
		game_manager.pause_game()
