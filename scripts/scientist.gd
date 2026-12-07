# The player character. Moves ONLY with the mouse:
#   Left click  -> walk to the clicked spot
#   Right click -> stop where you are
extends CharacterBody2D

# How fast the scientist walks (pixels per second).
@export var speed := 250.0

# Where the scientist is walking to, and whether it is walking at all.
var target := Vector2.ZERO
var moving := false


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
	if not moving:
		return

	# Close enough to the target? Then stop.
	if global_position.distance_to(target) < 5.0:
		moving = false
		return

	# Point toward the target and walk. move_and_slide() handles collisions,
	# so the scientist cannot walk through rocks.
	velocity = global_position.direction_to(target) * speed
	move_and_slide()

	# If we bumped into something solid (a rock), stop walking.
	if get_slide_collision_count() > 0:
		moving = false
