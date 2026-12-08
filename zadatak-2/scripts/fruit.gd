extends Area2D

signal collected(value: int)

@onready var sprite: Sprite2D = $Sprite
@onready var animation: AnimationPlayer = $Animation
@onready var collect_sound: AudioStreamPlayer = $CollectSound

@export var value: int = 1
var was_collected: bool = false

func _ready() -> void:
	sprite.frame = 1 if value > 1 else 0
	body_entered.connect(_on_body_entered)
	animation.play("bob")

func _on_body_entered(body: Node2D) -> void:
	if was_collected or not body.is_in_group("player"):
		return
	was_collected = true
	$Shape.set_deferred("disabled", true)
	set_deferred("monitoring", false)
	animation.process_mode = Node.PROCESS_MODE_ALWAYS
	animation.play("collect")
	collect_sound.play()
	collected.emit(value)
	await animation.animation_finished
	if collect_sound.playing:
		await collect_sound.finished
	queue_free()
