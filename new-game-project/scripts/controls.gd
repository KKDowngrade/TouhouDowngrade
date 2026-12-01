extends Control
@onready var button: Button = $VBoxContainer/Button


func _ready() -> void:
	button.grab_focus()

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
