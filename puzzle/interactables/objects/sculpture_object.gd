extends InteractableObject

@onready var sculpture: Node3D = $Sculpture

func _physics_process(delta: float) -> void:
	if Camera.state == Camera.State.LOCKED and NavigationManager.current_room == get_parent().get_parent():
		if Input.is_action_just_pressed("rotate_left"):
			sculpture.rotate_y(deg_to_rad(-45))
		if Input.is_action_just_pressed("rotate_right"):
			sculpture.rotate_y(deg_to_rad(45))

func trigger_event() -> void:
	Camera.move_to_transform(get_cam_target())
