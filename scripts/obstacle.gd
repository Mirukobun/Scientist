# An obstacle that breaks when the scientist bumps it (coins, armor).
#   Intact: solid (blocks the scientist) and touching it makes noise.
#   Broken: shows the broken picture, can be walked over, makes no more noise.
extends StaticBody2D

# Picture to show once broken. Each obstacle scene sets its own in the Inspector.
@export var broken_texture: Texture2D

var broken := false

@onready var sprite: Sprite2D = $Sprite2D
@onready var body_shape: CollisionShape2D = $CollisionShape2D
@onready var touch_area: Area2D = $TouchArea


# Runs once when the obstacle appears in the level.
func _ready() -> void:
	# The touch area is a bit bigger than the solid body,
	# so it notices the scientist right before they bump into it.
	touch_area.body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	# Only react to the scientist, and only once.
	if body.name != "Scientist" or broken:
		return

	broken = true
	sprite.texture = broken_texture
	# Turn off the solid shape so the scientist can walk over the pieces.
	# (set_deferred: physics settings can't change in the middle of a collision.)
	body_shape.set_deferred("disabled", true)

	# Tell the game (the main scene) that we made noise. See game.gd -> on_touched().
	get_tree().current_scene.on_touched(name)
