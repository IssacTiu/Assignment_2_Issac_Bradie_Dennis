extends Node3D

@export var next_room: Room

@onready var facing_normal = global_position.direction_to(%FacingNormal.global_position)

var facing: bool
var locked: bool

func _physics_process(_delta: float) -> void:
	if Camera.is_following():
		facing = facing_normal.dot(get_viewport().get_camera_3d().project_ray_normal(%InputPivot.global_position)) > 0
		if not facing:
			%InputPivot.global_position = get_viewport().get_camera_3d().unproject_position(global_position)
			%ClickArea.size.y = 131
		else:
			%InputPivot.global_position = get_viewport().get_camera_3d().unproject_position(%HiddenPosition.global_position)
			%ClickArea.size.y = 65
		%ClickArea.position = -%ClickArea.size/2

func unlock() -> void:
	locked = false

func _on_click_area_pressed() -> void:
	NavigationManager.move_to(next_room)
