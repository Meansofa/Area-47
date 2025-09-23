extends Control

#@onready var shader_preview := $ShaderPreviewSprite
@onready var next_scene := preload("res://main.tscn")

# List all the shaders you want to warm up
var shaders := [
	preload("res://Art/Themes/flash.tres"),
	preload("res://Art/Themes/fog.tres"),
	preload("res://Art/Themes/text_blend.tres")
]

func _ready() -> void:
	await warm_up_shaders()
	get_tree().change_scene_to_packed(next_scene)

func warm_up_shaders() -> void:
	for shader_mat in shaders:
		var dummy := Sprite2D.new()
		dummy.material = shader_mat
		add_child(dummy)
		dummy.hide()
		await get_tree().process_frame
		dummy.queue_free()
