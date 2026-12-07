# The main game scene. Runs the countdown clock shown in the top-right HUD.
extends Node2D

# How many seconds the player has. Change this number to make the level longer/shorter.
const TIME_LIMIT := 30.0

# Seconds left on the clock. Counts down every frame.
var time_left := TIME_LIMIT

# The text next to the clock icon. "%" finds nodes marked as unique names.
@onready var time_label: Label = %TimeLabel


# Runs every frame. "delta" is how many seconds passed since the last frame.
func _process(delta: float) -> void:
	# Pressing Escape goes back to the start menu.
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

	# Count down, but only while there is time left.
	if time_left > 0.0:
		time_left -= delta
		if time_left <= 0.0:
			time_left = 0.0
			# For now we only log it. Later: game over screen, etc.
			print("time is up!")

	# Show whole seconds, rounded up (so it shows 30 at the start, not 29).
	time_label.text = str(ceili(time_left))
