extends Node

@export var entity: Entity

func _ready() -> void:
	pass

func _on_entity_entity_damaged() -> void:
	if entity.health <= entity.max_health * 0.8:
		if $Timer2.is_stopped():
			$Timer2.start()
