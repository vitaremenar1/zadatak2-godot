extends CanvasLayer

signal retry_requested
signal menu_requested

@onready var retry_button: Button = $Center/Panel/Box/Buttons/RetryButton

func _ready() -> void:
	hide()
	retry_button.pressed.connect(retry_requested.emit)
	$Center/Panel/Box/Buttons/MenuButton.pressed.connect(menu_requested.emit)

func show_result(won: bool, score: int) -> void:
	$Center/Panel/Box/Title.text = "Košara je puna!" if won else "Kraj igre"
	$Center/Panel/Box/Result.text = "Bodovi: %d" % score
	show()
	retry_button.grab_focus()
