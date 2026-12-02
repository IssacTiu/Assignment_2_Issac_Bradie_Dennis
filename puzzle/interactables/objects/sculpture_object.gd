extends InteractableObject

var sculpture_scale := Vector3(0.3,0.3,0.3)
@onready var sculpture: Node3D = $Sculpture
@onready var sculpture_target = Node3D.new()

func _ready() -> void:
	Camera.cam_returning.connect(reset_rot)

func _physics_process(delta: float) -> void:
	if Camera.state == Camera.State.LOCKED and NavigationManager.current_room == get_parent().get_parent():
		handle_input()
	if sculpture.rotation != sculpture_target.rotation:
		var target_q: Quaternion = sculpture_target.basis.get_rotation_quaternion()
		var pivot_q: Quaternion = sculpture.basis.get_rotation_quaternion()
		if pivot_q.angle_to(target_q) < deg_to_rad(0.5):
			sculpture.basis = Basis(target_q).scaled(sculpture.basis.get_scale())
			return
		var current_scale: Vector3 = sculpture.basis.get_scale()
		sculpture.basis = Basis(pivot_q.slerp(target_q, 0.1)).scaled(current_scale)

func handle_input() -> void:
		if Input.is_action_just_pressed("rotate_left"):
			sculpture_target.rotate_y(deg_to_rad(-45))
		if Input.is_action_just_pressed("rotate_right"):
			sculpture_target.rotate_y(deg_to_rad(45))

func reset_rot() -> void:
	sculpture.rotation = Vector3(0,0,0)

func trigger_event() -> void:
	Camera.move_to_transform(get_cam_target())
