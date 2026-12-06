# Placeholder game scene. The real minigame will be built here later.
extends Node2D


# Runs every frame. Pressing Escape goes back to the start menu.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
