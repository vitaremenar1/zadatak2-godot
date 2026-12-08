extends Area2D

signal player_hit

@onready var animation: AnimatedSprite2D = $Animation

@export var speed: float = 40.0
@export var patrol_distance: float = 80.0

var direction: float = 1.0
var start_x: float

func _ready() -> void:
	start_x = position.x
	body_entered.connect(_on_body_entered)
	
func _physics_process(delta: float) -> void:
	# logika patroliranja
	position.x += direction * speed * delta
	if position.x >= start_x + patrol_distance:
		position.x = start_x + patrol_distance
		direction = -1.0
	elif position.x <= start_x - patrol_distance:
		position.x = start_x - patrol_distance
		direction = 1.0
	animation.flip_h = direction < 0

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_hit.emit()
