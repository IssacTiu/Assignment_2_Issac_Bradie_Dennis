class_name Interactable
extends Node3D

@export var facing_required := true
@export var object: InteractableObject

var facing := false

@onready var click_area: TextureButton = %InputPivot/ClickArea

func _physics_process(_delta: float) -> void:
	var cam := get_viewport().get_camera_3d()
	if cam == null or object == null:
		return
	var target: Vector3 = object.get_input_target()
	if cam.is_position_behind(target):
		hide_click_area()
		return
	%InputPivot.position = cam.unproject_position(target)
	facing = not facing_required or is_facing_camera(cam)
	if facing and Camera.is_following() and get_parent_node_3d() == NavigationManager.current_room:
		show_click_area()
	else:
		hide_click_area()

func is_facing_camera(cam: Camera3D) -> bool:
	var front : Vector3 = %FacingNormal.global_position - global_position
	return front.dot(cam.global_position - global_position) > 0.0

func show_click_area() -> void:
	click_area.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	click_area.visible = true

func hide_click_area() -> void:
	click_area.mouse_default_cursor_shape = Control.CURSOR_ARROW
	click_area.visible = false

#####Signals#####
func _on_click_area_pressed() -> void:
	#play sound
	object.trigger_event()
