extends Node

@export var current_room: Room

func _process(delta: float) -> void:
	if Camera.global_position != current_room.global_position:
		Camera.global_position = Camera.global_position.lerp(current_room.global_position, 4.0 * delta)

func move_to(r: Room) -> void:
	current_room = r
