extends InteractableObject

@export var answer : Array[int]

@onready var grid = [%ShapeButton, %ShapeButton2, %ShapeButton3,
					 %ShapeButton4, %ShapeButton5, %ShapeButton6,
					 %ShapeButton7, %ShapeButton8, %ShapeButton9]

func _ready() -> void:
	Camera.cam_returning.connect(hide_num_pad)

func _process(_delta: float) -> void:
	var cam := get_viewport().get_camera_3d()
	var target: Vector3 = %GridPadTarget.global_position
	%GridPad.position = cam.unproject_position(target)
	if $GridPad.visible == true:
		check_solution()

func correct_answer() -> void:
	Ui.level_complete()

func trigger_event() -> void:
	Camera.move_to_transform(get_cam_target())
	await Camera.cam_locked
	show_num_pad()

func check_solution() -> void:
	for square in grid.size():
		if grid[square].get_value() != answer[square]:
			return
	correct_answer()

func show_num_pad() -> void:
	%GridPad.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	%GridPad.visible = true

func hide_num_pad() -> void:
	%GridPad.mouse_default_cursor_shape = Control.CURSOR_ARROW
	%GridPad.visible = false
