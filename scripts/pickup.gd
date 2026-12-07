# Something the scientist can touch (coin, armor, portal, ...).
# Shared by every such scene; each one sets its own values in the Inspector.
extends Area2D

# Name printed in the log when touched.
@export var item_name := "item"
# Should it disappear after being touched? (Coins yes, the portal no.)
@export var remove_on_touch := true


# Runs once when the pickup appears in the level.
func _ready() -> void:
	# body_entered fires when a physics body (like the scientist) touches this area.
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	# Only react to the scientist, not to other things.
	if body.name != "Scientist":
		return

	# For now the "effect" is just a log message. Real effects come later.
	print("Touched: ", item_name)

	# Remove it from the level.
	if remove_on_touch:
		queue_free()
