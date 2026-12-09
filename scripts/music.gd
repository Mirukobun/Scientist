# Background music. This script is an "autoload" (see Project Settings -> Globals),
# so it is created once when the game starts and keeps playing across all scenes.
extends AudioStreamPlayer


func _ready() -> void:
	stream = preload("res://assets/audio/sneaky_music.mp3")
	# Play the song again from the start when it ends.
	stream.loop = true
	# A bit quieter, so the dragon's snoring can be heard over it.
	volume_db = -8.0
	# Keep playing even when the game is paused (end dialog).
	process_mode = Node.PROCESS_MODE_ALWAYS
	play()
