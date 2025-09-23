extends StaticBody2D

@onready var game_manager = get_tree().root.get_node("Main")
@onready var close: Sprite2D = $Close
@onready var open: Sprite2D = $Open
@onready var closed_collision: CollisionShape2D = $ClosedCollision

const SQUEAKY_GATE_55689 = preload("uid://b75nm3ektw77l")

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
	print("random_room: ", random_room.name)
	random_room.reset_room()

	var viewport_height = 640
	random_room.position.y = (game_manager.room_number - 1) * viewport_height * -1 #room_number is decreased by 1 because the starting position is at y 0
	random_room.position.x = 0

func get_random_room() -> Node:
	var rooms: Array = []
	for room in get_parent().get_parent().get_children():
		if room != get_parent() and room.is_in_group("room"):
			if str(room.name).is_valid_int():
				if skip_room(room):
					continue
				rooms.append(room)
			elif special_room_number(room):
				return room
	
	if rooms.is_empty():
		return null
	return rooms[randi() % rooms.size()]

#Check if the player is in a special room designed for that room_number
func special_room_number(room) -> bool:
	var regex = RegEx.new()
	regex.compile("\\d+")
	var result = regex.search(str(room.name))
	if result and int(result.get_string()) == game_manager.room_number:
		print("room.name matches game_manager.room_number exactly")
		return true
	return false

#if room should be skipped return true, else false
func skip_room(room) -> bool:
	if int(room.name) == 0: return true #0 is a default unaltered room for easy room startup
	
	#check if player can play hard rooms
	if int(room.name) >= 8: #8 and up are hard rooms
		return not game_manager.room_number > 10 #only unlocked after reaching level 10, return true(skip) if not more than level 10
		
	return false


func _on_key_detector_area_entered(area: Area2D) -> void:
	if area.name == "key":
		AudioManager._play_from_until(SQUEAKY_GATE_55689, 0.0, 1, 2)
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
