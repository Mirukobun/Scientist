# The sleeping dragon. It is solid (you cannot walk through it),
# and a slightly bigger "touch area" around it notices when the scientist bumps it.
extends StaticBody2D

@onready var touch_area: Area2D = $TouchArea


# Runs once when the dragon appears in the level.
func _ready() -> void:
	touch_area.body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Scientist":
		print("you touch the dragon")
