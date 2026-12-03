extends InteractableObject

func _physics_process(_delta: float) -> void:
	if Camera.state == Camera.State.LOCKED and NavigationManager.current_room == get_parent().get_parent():
		handle_input()

func handle_input() -> void:
	pass

func trigger_event() -> void:
	Camera.move_to_transform(get_cam_target())
