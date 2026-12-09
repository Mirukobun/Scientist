# The sleeping dragon. It is solid (you cannot walk through it),
# and a slightly bigger "touch area" around it notices when the scientist bumps it.
# It slowly wakes up as the noise level rises.
# It also snores: the closer the scientist gets, the louder (silent beyond Snore's max_distance).
extends StaticBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var touch_area: Area2D = $TouchArea
@onready var snore: AudioStreamPlayer2D = $Snore


# Runs once when the dragon appears in the level.
func _ready() -> void:
	touch_area.body_entered.connect(_on_body_entered)
	# Keep snoring forever (restart the sound when it ends).
	snore.stream.loop = true


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Scientist":
		# Tell the game (the main scene) that the dragon was touched.
		get_tree().current_scene.on_touched("dragon")


# Called by the game whenever the noise level changes.
#   0 noise -> sleeping
#   1 noise -> eye barely open
#   2 noise -> eyes open (one more noise and you lose)
func react_to_noise(level: int) -> void:
	if level >= 2:
		sprite.play("awake")
	elif level == 1:
		sprite.play("half_awake")
	else:
		sprite.play("sleep")
