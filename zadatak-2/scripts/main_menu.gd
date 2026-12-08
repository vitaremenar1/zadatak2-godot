extends Control

const LEVEL_SCENE := "res://scenes/level.tscn"

@onready var play_button: Button = $Center/Box/PlayButton

func _ready() -> void:
	$Center/Box/QuitButton.pressed.connect(get_tree().quit)
	play_button.pressed.connect(_on_play_pressed)
	play_button.grab_focus()

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file(LEVEL_SCENE)
