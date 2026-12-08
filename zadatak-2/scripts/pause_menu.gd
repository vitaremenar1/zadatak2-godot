extends CanvasLayer

signal menu_requested

@onready var resume_button: Button = $Center/Panel/Box/ResumeButton
@onready var music_slider: HSlider = $Center/Panel/Box/MusicSlider
@onready var sfx_slider: HSlider = $Center/Panel/Box/SfxSlider

func _ready() -> void:
	hide()
	resume_button.pressed.connect(_toggle_pause)
	$Center/Panel/Box/MenuButton.pressed.connect(menu_requested.emit)
	_connect_volume(music_slider, "Music")
	_connect_volume(sfx_slider, "SFX")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		_toggle_pause()

func _toggle_pause() -> void:
	get_tree().paused = not get_tree().paused
	visible = get_tree().paused
	if visible:
		resume_button.grab_focus()
	else:
		var focused := get_viewport().gui_get_focus_owner()
		if focused:
			focused.release_focus()

func _connect_volume(slider: HSlider, bus_name: String) -> void:
	var bus := AudioServer.get_bus_index(bus_name)
	if bus == -1:
		slider.editable = false
		return
	slider.value = 0.0 if AudioServer.is_bus_mute(bus) else clampf(db_to_linear(AudioServer.get_bus_volume_db(bus)), 0.0, 1.0)
	slider.value_changed.connect(_on_volume_changed.bind(bus))

func _on_volume_changed(value: float, bus: int) -> void:
	AudioServer.set_bus_mute(bus, value <= 0.0)
	AudioServer.set_bus_volume_db(bus, linear_to_db(maxf(value, 0.0001)))
