@tool
extends StaticBody2D

@onready var open: Sprite2D = $Open
@onready var close: Sprite2D = $Close
#@onready var e: RichTextLabel = $E
@onready var area_2d: Area2D = $Area2D
@onready var interact: Sprite2D = $interact

const key_scene = preload("uid://dorl7g4q35u11")

var player : CharacterBody2D
var has_key : bool = false #turns true if it gets picked against all other chests(see Room.tscn and check the "Object" TileMapLayer node script
#
func _input(event):
	if interact.visible and event.is_action_pressed("interact"):
		open_chest()

func _ready() -> void:
	await get_tree().process_frame
	interact.visible = false
	open.visible = false
	close.visible = true

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		player = body
		if close.visible:
			interact.visible = true
		else:
			interact.visible = false

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		interact.visible = false
	
func open_chest():
	close.visible = false
	open.visible = true
	area_2d.set_deferred("monitoring", false)
	area_2d.set_deferred("monitorable", false)
	area_2d.set_deferred("visible", false)
	
	if has_key:
		var key = key_scene.instantiate()
		key.position = self.global_position
		
		player.add_child(key)
		key.start_following(player)

#called 
func reset():
	close.visible = true
	open.visible = false
	has_key = false
	area_2d.set_deferred("monitoring", true)
	area_2d.set_deferred("monitorable", true)
	area_2d.set_deferred("visible", true)
