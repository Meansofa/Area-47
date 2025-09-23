extends StaticBody2D

@onready var game_manager = get_tree().root.get_node("Main")
@onready var close: Sprite2D = $Close
@onready var open: Sprite2D = $Open
@onready var closed_collision: CollisionShape2D = $ClosedCollision

func _ready() -> void:
	await get_tree().process_frame
	open.visible = false
	close.visible = true
	closed_collision.disabled = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		game_manager.room_number += 1
		teleport_room() #position the next room after opening the door
		
		reset_door()

func teleport_room():
	var random_room = get_random_room()
	random_room.reset_room()

	var viewport_height = 640
	random_room.position.y = (game_manager.room_number - 1) * viewport_height * -1 #room_number is decreased by 1 because the starting position is at y 0
	random_room.position.x = 0

func get_random_room() -> Node:
	var rooms: Array = []
	for room in get_parent().get_parent().get_children():
		if room != get_parent() and room.is_in_group("room"):
			if special_room_number(room):
				return room
			if one_time_room(room): #skip special rooms since they were already used
				continue
			rooms.append(room)
	
	if rooms.is_empty():
		return null
	return rooms[randi() % rooms.size()]

#Check if the player is in a special room designed for that room_number
func special_room_number(room) -> bool:
	if int(room.name) == game_manager.room_number:
		return true

	#room.name == str(Variables.room_number): #The room must have the node name of just a numer
	return false

func one_time_room(room) -> bool:
	match int(room.name):
		1: return true
		2: return true
		_: return false

func _on_key_detector_area_entered(area: Area2D) -> void:
	if area.name == "key":
		open_door()
		area.queue_free()

func open_door():
	open.visible = true
	close.visible = false
	closed_collision.call_deferred("set_disabled", true)

func reset_door():
	open.visible = false
	close.visible = true
	closed_collision.call_deferred("set_disabled", false)
