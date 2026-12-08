extends CharacterBody2D

@export var speed: float = 160.0
@export var jump_force: float = 500.0
@export var gravity: float = 900.0

@onready var animation: AnimatedSprite2D = $Animation
@onready var jump_sound: AudioStreamPlayer = $JumpSound

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -jump_force
		jump_sound.pitch_scale = randf_range(0.9, 1.1)
		jump_sound.play()
		
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * speed
	
	move_and_slide()
	
	_update_animation(direction)

func _update_animation(direction: float) -> void:
	if direction != 0:
		animation.flip_h = direction < 0
		
	if not is_on_floor():
		animation.play("jump" if velocity.y < 0 else "fall")
	elif direction != 0:
		animation.play("run")
	else:
		animation.play("idle")
