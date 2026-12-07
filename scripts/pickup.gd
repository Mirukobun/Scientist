# Something the scientist can pick up (coin, armor, ...).
# Shared by every pickup scene; each one sets its own item_name in the Inspector.
extends Area2D

# Name printed in the log when picked up.
@export var item_name := "item"


# Runs once when the pickup appears in the level.
func _ready() -> void:
	# body_entered fires when a physics body (like the scientist) touches this area.
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	# Only react to the scientist, not to other things.
	if body.name != "Scientist":
		return

	# For now the "effect" is just a log message. Real effects come later.
	print("Picked up: ", item_name)

	# Remove the pickup from the level.
	queue_free()
