extends Node2D

const FRUIT := preload("res://scenes/fruit.tscn")
const MENU_SCENE := "res://scenes/main_menu.tscn"
const TIME_LIMIT := 60.0

var score: int = 0
var remaining: int = 0
var time_left: float = TIME_LIMIT
var game_over: bool = false

@onready var hud = $HUD
@onready var pause_menu = $PauseMenu
@onready var end_screen = $EndScreen
@onready var player: CharacterBody2D = $Player
@onready var death_sound: AudioStreamPlayer = $DeathSound

func _ready() -> void:
	get_tree().paused = false
	for fruit in $Fruits.get_children():
		fruit.collected.connect(_on_fruit_collected)
		remaining += 1

	for point in $SpawnPoints.get_children():
		_spawn_fruit(point.global_position)

	for slime in get_tree().get_nodes_in_group("slimes"):
		slime.player_hit.connect(_on_player_hit)

	pause_menu.menu_requested.connect(_go_to_menu)
	end_screen.retry_requested.connect(_on_retry_requested)
	end_screen.menu_requested.connect(_go_to_menu)

	hud.show_score(score, remaining)
	hud.show_time(time_left, TIME_LIMIT)

func _spawn_fruit(at: Vector2) -> void:
	var fruit = FRUIT.instantiate()
	fruit.position = $Fruits.to_local(at)
	fruit.collected.connect(_on_fruit_collected)
	$Fruits.add_child(fruit)
	remaining += 1

func _process(delta: float) -> void:
	if game_over:
		return
	time_left = maxf(0.0, time_left - delta)
	hud.show_time(time_left, TIME_LIMIT)
	if time_left <= 0.0:
		_finish(false)
	elif player.global_position.y > 400.0:
		_on_player_hit()

func _on_fruit_collected(value: int) -> void:
	if game_over:
		return
	score += value
	remaining -= 1
	hud.show_score(score, remaining)
	if remaining == 0:
		_finish(true)

func _on_player_hit() -> void:
	if game_over:
		return
	player.hide()
	death_sound.play()
	_finish(false)

func _finish(won: bool) -> void:
	if game_over:
		return
	game_over = true
	# Završetak izvan fizikalnog signala (body_entered).
	_show_end.call_deferred(won)

func _show_end(won: bool) -> void:
	pause_menu.hide()
	$Music.stop()
	pause_menu.process_mode = Node.PROCESS_MODE_DISABLED
	get_tree().paused = true
	end_screen.show_result(won, score)

func _on_retry_requested() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _go_to_menu() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(MENU_SCENE)
