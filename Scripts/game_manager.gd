extends Node2D

@export var game_over: PanelContainer 
@export var room_display: RichTextLabel 

signal room_number_changed(new_value: int)

var room_number: int = 1:
	set(value):
		room_number = value
		room_number_changed.emit(room_number)
		print("Room Number: ", room_number)

func _ready():
	await get_tree().process_frame
	room_number_changed.emit(room_number)
	game_over.visible = false


func _on_player_player_dead() -> void:
	await get_tree().create_timer(3).timeout
	game_over.visible = true
	room_display.visible = true

func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()
