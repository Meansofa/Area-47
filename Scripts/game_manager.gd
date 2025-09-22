extends Node2D

signal room_number_changed(new_value: int)

var room_number: int = 1:
	set(value):
		room_number = value
		room_number_changed.emit(room_number)
		print("Room Number: ", room_number)
