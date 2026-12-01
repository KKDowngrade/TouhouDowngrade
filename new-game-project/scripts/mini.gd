extends Area2D

@export var deviation: float = 1
@export var frequency: float = 0.01
@export var speed: float = 200
@export var bullet_scene: PackedScene
@onready var mini: Area2D = $"."
func _physics_process(delta: float) -> void:
	position.y += speed * delta
	position.x += sin(position.y * frequency) * deviation


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func take_damage(amount: int) -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	body._taken_damage()


func _on_timer_timeout() -> void:
	var bullet = bullet_scene.instantiate()
	add_sibling(bullet)
	bullet.global_position = mini.global_position
