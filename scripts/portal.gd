# The exit portal. Walking into it wins the game.
extends Area2D


# Runs once when the portal appears in the level.
func _ready() -> void:
	# body_entered fires when a physics body (like the scientist) touches this area.
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Scientist":
		# Tell the game (the main scene). See game.gd -> on_touched().
		get_tree().current_scene.on_touched("portal")
