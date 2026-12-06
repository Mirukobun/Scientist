# Start menu: shows the title and two buttons (Play and Quit).
extends Control

# The scene to load when the player presses Play.
const GAME_SCENE := "res://scenes/game.tscn"

# Grab the buttons from the scene tree. "%" finds nodes marked as unique names.
@onready var play_button: TextureButton = %PlayButton
@onready var quit_button: TextureButton = %QuitButton


# Runs once when the menu appears.
func _ready() -> void:
	# When a button is clicked, call the matching function below.
	play_button.pressed.connect(_on_play_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

	# Give Play keyboard focus so pressing Enter/Space starts the game too.
	play_button.grab_focus()


# Play: switch from the menu to the game scene.
func _on_play_pressed() -> void:
	get_tree().change_scene_to_file(GAME_SCENE)


# Quit: close the game window.
func _on_quit_pressed() -> void:
	get_tree().quit()
