extends Node2D

@export var entity: Entity
@export var bullet_scene: PackedScene
@export var path_follow: PathFollow2D
@export var bullet_scene2: PackedScene
var boss_active: bool = false
@onready var area_2d: Area2D = $Path2D/PathFollow2D/Area2D

func _ready() -> void:
	EventBus.boss3_status.connect(_on_boss_status_chaged)
	entity.entity_damaged.connect(_on_entity_damaged)
	EventBus.boss_health_changed.emit(entity.health, entity.max_health)
	entity.is_invulnerable = true
	
	
func _physics_process(delta: float) -> void:
	if boss_active == true:
		path_follow.progress_ratio += 0.1 * delta
		entity.is_invulnerable = false
	else:
		return

func _on_boss_status_chaged(mode: bool) -> void:
	boss_active = mode

	

func _on_entity_damaged() -> void:
	EventBus.boss_health_changed.emit(entity.health, entity.max_health)
	if entity.health <= 0:
		EventBus.boss_killed.emit()


func attack_circular(amount: int, radius: float, rotation_offset: float) -> void:
	var direction: Vector2 = Vector2.UP.rotated(rotation_offset)
	var rotation_amount: float = TAU / amount
	for i in amount:
		var bullet0 = bullet_scene2.instantiate()
		add_sibling(bullet0)
		bullet0.global_position = area_2d.global_position
		bullet0.global_position += (direction * radius).rotated(rotation_amount * i)
		bullet0.direction = (direction).rotated(rotation_amount * i)

func _on_timer_timeout() -> void:
	if boss_active == false:
		return
	attack_circular(10,100.0, 0.0)
	attack_circular(10, 120.0, 0.1)
	attack_circular(10, 130.0, 0.2)
	attack_circular(10, 140.0, 0.3)
	


func _on_timer_2_timeout() -> void:
	if boss_active == false:
		return
	var bullet = bullet_scene.instantiate()
	add_sibling(bullet)
	bullet.global_position = area_2d.global_position
	
