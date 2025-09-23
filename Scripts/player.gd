extends CharacterBody2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var speed: float = 100.0
@export var joystick : TouchScreenJoystick

var is_shielding: bool = false

func _physics_process(_delta: float) -> void:
	# If shielding, skip movement animation overrides
	if is_shielding:
		return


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


func _on_shield_pressed() -> void:
	is_shielding = true
	collision_shape_2d.set_deferred("disabled", true)
	collision_shape_2d.set_deferred("visible", false)
	animated_sprite_2d.play("shield")

	# Wait until shield animation finishes, then unlock
	await animated_sprite_2d.animation_finished
	await get_tree().create_timer(1).timeout
	collision_shape_2d.set_deferred("disabled", false)
	collision_shape_2d.set_deferred("visible", true)
	is_shielding = false
	

func _dead():
	set_physics_process(false)
