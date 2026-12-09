# The main game scene. Keeps track of the rules:
#   - start dialog: shows the mouse controls, the game begins when Start is pressed
#   - countdown clock (lose when it hits 0)
#   - noise level (lose when it reaches MAX_NOISE)
#   - reaching the portal (win)
# and shows the end dialog when the game is over.
extends Node2D

# How many seconds the player has. Change this number to make the level longer/shorter.
const TIME_LIMIT := 30.0
# How many touches (dragon, coins, armor) wake the dragon up.
const MAX_NOISE := 3

# Pictures shown in the end dialog (set in the Inspector on the Game node).
@export var win_texture: Texture2D   # reached the portal
@export var lose_texture: Texture2D  # dragon woke up or the clock ran out

# Seconds left on the clock. Counts down every frame.
var time_left := TIME_LIMIT
# Current noise level. Goes up by 1 for every touch.
var noise := 0
# Becomes true when the player presses Start.
var started := false
# Becomes true once we won or lost, so nothing else happens after that.
var game_over := false

# HUD and dialog parts. "%" finds nodes marked as unique names.
@onready var time_label: Label = %TimeLabel
@onready var start_dialog: CanvasLayer = $StartDialog
@onready var end_dialog: CanvasLayer = $EndDialog
@onready var end_image: TextureRect = %EndImage
@onready var dragon := $Dragon


# Runs once when the game scene starts.
func _ready() -> void:
	# Hook up the buttons of both dialogs.
	%StartButton.pressed.connect(_on_start_pressed)
	%RestartButton.pressed.connect(_on_restart_pressed)
	%MenuButton.pressed.connect(_on_menu_pressed)


# Runs every frame. "delta" is how many seconds passed since the last frame.
func _process(delta: float) -> void:
	# The clock only runs while the game is being played.
	if not started or game_over:
		return

	# Count down the clock.
	time_left = max(time_left - delta, 0.0)
	# Show whole seconds, rounded up (so it shows 30 at the start, not 29).
	time_label.text = str(ceili(time_left))

	if time_left == 0.0:
		end_game(lose_texture)


# Called by obstacles (coins, armor), the portal and the dragon when the scientist touches them.
func on_touched(item_name: String) -> void:
	if game_over:
		return

	# The portal is the exit: reaching it wins the game.
	if item_name == "portal":
		end_game(win_texture)
		return

	# Everything else (dragon, coins, armor) makes noise and wakes the dragon a bit more.
	noise += 1
	dragon.react_to_noise(noise)

	if noise >= MAX_NOISE:
		end_game(lose_texture)


# Shows the end dialog with a picture (win or lose) and freezes the game.
func end_game(picture: Texture2D) -> void:
	game_over = true
	end_image.texture = picture
	end_dialog.visible = true
	# Pause everything (scientist, timer, animations). The dialog still works
	# because its process_mode is set to "Always" in the scene.
	get_tree().paused = true


# Start button: hide the controls dialog and start the clock.
# (While the dialog is visible it covers the screen and catches all clicks,
# so the scientist can't move before Start is pressed.)
func _on_start_pressed() -> void:
	start_dialog.visible = false
	started = true


# Restart button: unpause and load this level again from the start.
func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


# X button: unpause and go back to the start menu.
func _on_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
