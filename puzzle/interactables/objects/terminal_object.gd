extends InteractableObject

@export var answer : String

#func _ready() -> void:
#	Camera.cam_returning.connect(hide_num_pad)

func _process(_delta: float) -> void:
	var cam := get_viewport().get_camera_3d()
	var target: Vector3 = %GridPadTarget.global_position
	%InputPivot.position = cam.unproject_position(target)

#func correct_answer() -> void:
	#Ui.level_complete()

func trigger_event() -> void:
	Camera.move_to_transform(get_cam_target())
	await Camera.cam_locked
	show_num_pad()

func show_num_pad() -> void:
	%GridPad.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	%GridPad.visible = true

func hide_num_pad() -> void:
	%GridPad.mouse_default_cursor_shape = Control.CURSOR_ARROW
	%GridPad.visible = false
