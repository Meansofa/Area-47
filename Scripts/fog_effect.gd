extends ParallaxBackground

@onready var game_manager = get_tree().root.get_node("Main")
@onready var color_rect: ColorRect = $ParallaxLayer/ColorRect
const FOG = preload("uid://b3wekspvjkkmo")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	game_manager.connect("room_number_changed", change_fog_density)
	

func change_fog_density(room_number):
	var modified_room_num = ((room_number - 1) % 10) + 1

	var density_value : float = remap(modified_room_num, 1.0, 10.0, 0.1, 0.80)
	FOG.set_shader_parameter("density", density_value)
	print("density_value: ", density_value)
	
