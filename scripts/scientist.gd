# The player character. Moves ONLY with the mouse:
#   Left click  -> walk to the clicked spot
#   Right click -> stop where you are
extends CharacterBody2D

# How fast the scientist walks (pixels per second).
@export var speed := 250.0

# Where the scientist is walking to, and whether it is walking at all.
var target := Vector2.ZERO
var moving := false

# The animated picture of the scientist ("idle" and "run" animations).
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


# Runs once when the scientist appears in the level.
func _ready() -> void:
	# Sounds in the level (like the dragon snoring) are heard from the scientist's
	# position, so they get louder as the scientist walks closer.
	$AudioListener2D.make_current()


# Called when a mouse click (or other input) happens.
func _unhandled_input(event: InputEvent) -> void:
	# We only care about mouse buttons being pressed down.
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			# Remember the clicked spot and start walking there.
			target = get_global_mouse_position()
			moving = true
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			moving = false


# Runs every physics frame (60 times per second). Does the actual movement.
func _physics_process(_delta: float) -> void:
	# Close enough to the target? Then stop.
	if moving and global_position.distance_to(target) < 5.0:
		moving = false

	if moving:
		# Point toward the target and walk. move_and_slide() handles collisions,
		# so the scientist cannot walk through rocks.
		velocity = global_position.direction_to(target) * speed
		move_and_slide()

		# If we bumped into something solid (a rock), stop walking.
		if get_slide_collision_count() > 0:
			moving = false

	_update_animation()


# Picks the right animation and which way the scientist faces.
func _update_animation() -> void:
	if moving:
		sprite.play("run")
		# The drawings face right, so mirror them when walking left.
		sprite.flip_h = velocity.x < 0
	else:
		sprite.play("idle")
