extends Node

var room_number: int = 1:
	set(value):
		if room_number != value:
			room_number = value
			emit_signal("room_number_changed", room_number)


signal room_number_changed(new_value) #- The (new_value) part is just a parameter name. It means: “When this signal is emitted, it should pass one argument, and I’ll call it new_value.”
