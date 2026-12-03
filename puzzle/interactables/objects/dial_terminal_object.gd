extends InteractableObject

@export var lights: Array[SpotLight3D]
@export var sensitivity := 0.01
@export var spin_axis = Vector3.BACK

var active_dial: Node3D = null
var dragging := false
var locked := false
var mouse_capture_pos := Vector2.ZERO

@onready var dials = [%RedDial, %GreenDial, %BlueDial]
  
func _ready() -> void:
	for dial in dials:
		var area := dial.get_node("Area3D") as Area3D
		area.input_event.connect(_on_dial_input.bind(dial))
		area.mouse_entered.connect(_on_mouse_entered)
		area.mouse_exited.connect(_on_mouse_exited)

func _physics_process(_delta: float) -> void:
	if Camera.state == Camera.State.LOCKED and NavigationManager.current_room == get_parent().get_parent():
		locked = true
	else: locked = false
	sync_lights()

func _on_dial_input(_camera: Camera3D, event: InputEvent,
		_event_position: Vector3, _normal: Vector3, _shape_idx: int,
		dial: Node3D) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		dragging = event.pressed
		active_dial = dial if event.pressed else null
		if dragging:
			mouse_capture_pos = get_viewport().get_mouse_position()
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	if locked:
		if not dragging or active_dial == null:
			return
		if event is InputEventMouseMotion:
			var delta: float = event.relative.x * sensitivity
			active_dial.rotate_object_local(spin_axis, delta)
		elif event is InputEventMouseButton \
				and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
			dragging = false
			active_dial = null
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			Input.warp_mouse(mouse_capture_pos)

func trigger_event() -> void:
	Camera.move_to_transform(get_cam_target())

func sync_lights() -> void:
	lights[0].rotation.z = dials[0].rotation.z
	lights[1].rotation.z = dials[1].rotation.z
	lights[2].rotation.z = dials[2].rotation.z

func _on_mouse_entered() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
