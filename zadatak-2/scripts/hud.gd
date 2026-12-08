extends CanvasLayer

@onready var score_label: Label = $Margin/Row/ScoreLabel
@onready var fruits_label: Label = $Margin/Row/FruitsLabel

@onready var time_label: Label = $Margin/Row/TimeLabel
@onready var time_bar: ProgressBar = $Margin/Row/TimeBar

func show_score(score: int, remaining: int) -> void:
	score_label.text = "Bodovi: %d" % score
	fruits_label.text = "Voće: %d" % remaining

func show_time(time_left: float, total: float) -> void:
	time_bar.max_value = total
	time_bar.value = maxf(0.0, time_left)
	time_label.text = "%d s" % ceili(maxf(0.0, time_left))
	if time_left <= 10.0:
		time_label.add_theme_color_override("font_color", Color.RED)
	else:
		time_label.remove_theme_color_override("font_color")
