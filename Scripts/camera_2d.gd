extends Camera2D

@onready var game_manager = get_tree().root.get_node("Main")

@export var player_path: NodePath   # assign your Player node in the inspector

var step_size: int = 640   # how tall each "screen" or room is
var player: Node2D
var current_step: int = -1

func _ready():
	game_manager.connect("room_number_changed", _change_camera_position)
	#step_size = int(get_viewport().get_visible_rect().size.y)
	
	var viewport_x = int(get_viewport().get_visible_rect().size.x)
	limit_right = viewport_x

func _change_camera_position(room_number):
	
	var new_pos : float = (room_number) * step_size * -1
	self.position.y = new_pos
	
	_change_camera_limit(room_number)

func _change_camera_limit(room_number):
	limit_bottom = limit_top
	
	var new_pos : int = (room_number) * step_size * -1
	limit_top = new_pos
