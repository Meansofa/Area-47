extends CharacterBody2D

@onready var game_manager: Node2D = $".."
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var speed: float = 120.0
@export var joystick : TouchScreenJoystick
@export var bleeding_screen : TextureRect

signal player_dead

var is_shielding: bool = false
var lives = 4
const SLAP_HURT_PAIN_SOUND_EFFECT_262618 = preload("uid://3d1lxttfc7qp")
var is_dead : bool

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Shield"):
		shield()

func _ready():
	await get_tree().process_frame
	game_manager.connect("room_number_changed", heal)
	is_dead = false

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
	shield()
	
func shield() -> void:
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
	if is_dead:
		return
	is_dead = true
	set_physics_process(false)
	emit_signal("player_dead")
	animated_sprite_2d.play("dead")


func hurt(damage : int):
	var mat = preload("res://Art/Themes/flash.tres")
	animated_sprite_2d.material = mat
	await get_tree().create_timer(0.2).timeout
	animated_sprite_2d.material = null
	
	if is_dead:
		return
	lives -= damage
	print("lives: ", lives)
	AudioManager._play_sound_pitch(SLAP_HURT_PAIN_SOUND_EFFECT_262618, 0.7, 1)
	
	bleeding_screen.visible = true
	bleeding_screen.change_screen(lives)
	if lives <= 0:
		_dead()

func heal(room_number):
	if room_number % 11 == 0:
		lives = 4
		bleeding_screen.visible = false
	elif room_number % 4 == 0 and lives < 4:
		lives += 1
		bleeding_screen.change_screen(lives)
		
