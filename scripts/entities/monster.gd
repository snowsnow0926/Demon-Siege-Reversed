## 魔物控制器
## 处理单个魔物的行为
class_name Monster
extends CharacterBody2D

# 信号定义
signal died(monster: Node2D)

# 魔物属性
var monster_type: Enums.MonsterType = Enums.MonsterType.SKELETON_WARRIOR
var monster_health: int = Constants.MONSTER_BASE_HEALTH
var monster_max_health: int = Constants.MONSTER_BASE_HEALTH
var monster_damage: int = Constants.MONSTER_BASE_DAMAGE
var monster_attack_speed: float = Constants.MONSTER_BASE_ATTACK_SPEED
var monster_move_speed: float = Constants.MONSTER_BASE_MOVE_SPEED
var attack_cooldown: float = 0.0

# 全局加成
var damage_multiplier: float = 1.0
var health_multiplier: float = 1.0
var move_speed_multiplier: float = 1.0
var attack_speed_multiplier: float = 1.0

# 节点引用
@onready var sprite: ColorRect = $Sprite2D
@onready var health_bar: ProgressBar = $HealthBar
@onready var hitbox: Area2D = $Hitbox

# 目标引用
var target: Node2D = null

func _ready() -> void:
	health_bar.max_value = monster_max_health
	health_bar.value = monster_health
	health_bar.visible = false

	collision_layer = 0b0100
	collision_mask = 0b1000

func _physics_process(delta: float) -> void:
	if attack_cooldown > 0:
		attack_cooldown -= delta

	if not target or not is_instance_valid(target):
		target = _find_nearest_target()

	if target and is_instance_valid(target):
		var direction = (target.global_position - global_position).normalized()
		velocity = direction * monster_move_speed * move_speed_multiplier
		move_and_slide()

		var distance = global_position.distance_to(target.global_position)
		if distance < Constants.MONSTER_ATTACK_RANGE and attack_cooldown <= 0:
			_attack()

func _find_nearest_target() -> Node2D:
	var hero = get_node_or_null("/root/GameMain/World/Hero")
	if hero and is_instance_valid(hero):
		return hero
	return null

func take_damage(damage: int) -> void:
	var actual_damage = int(float(damage) * damage_multiplier)
	monster_health -= actual_damage

	health_bar.visible = true
	health_bar.value = monster_health

	if monster_health <= 0:
		die()

func die() -> void:
	died.emit(self)
	queue_free()

func _attack() -> void:
	if target and is_instance_valid(target):
		attack_cooldown = 1.0 / (monster_attack_speed * attack_speed_multiplier)

		var hero = target as CharacterBody2D
		if hero and hero.has_method("take_damage_from_monster"):
			hero.take_damage_from_monster(int(float(monster_damage) * damage_multiplier))
