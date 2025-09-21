extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var speed: float = 100.0
@export var joystick : TouchScreenJoystick

func _physics_process(_delta: float) -> void:
	var direction = Input.get_vector("left", "right", "up", "down")
	
	if joystick and joystick.is_pressing: #For Mouse/Touch Screen
		var dir := joystick.get_direction()
		var factor := joystick.get_factor()
		velocity = dir * speed * factor
	elif direction != Vector2.ZERO: #For WASD / PC
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO

	if velocity != Vector2.ZERO:
		animated_sprite_2d.play("run")
		if velocity.x != 0:
			animated_sprite_2d.flip_h = velocity.x < 0
	else:
		animated_sprite_2d.play("default")
	
	# Move the player
	move_and_slide()
