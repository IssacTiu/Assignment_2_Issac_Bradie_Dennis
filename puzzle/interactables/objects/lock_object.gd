extends InteractableObject

@export var answer : String

var current_attempt := ""
var texture_dict = {
	0: preload("res://images/lcd_numbers/lcd_0.png"),
	1: preload("res://images/lcd_numbers/lcd_1.png"),
	2: preload("res://images/lcd_numbers/lcd_2.png"),
	3: preload("res://images/lcd_numbers/lcd_3.png"),
	4: preload("res://images/lcd_numbers/lcd_4.png"),
	5: preload("res://images/lcd_numbers/lcd_5.png"),
	6: preload("res://images/lcd_numbers/lcd_6.png"),
	7: preload("res://images/lcd_numbers/lcd_7.png"),
	8: preload("res://images/lcd_numbers/lcd_8.png"),
	9: preload("res://images/lcd_numbers/lcd_9.png"),
	10: preload("res://images/lcd_numbers/lcd_blank.png") }
var attempt_pointer = 0

@onready var digits =[%Digit0,%Digit1,%Digit2,%Digit3,%Digit4,%Digit5]

func _ready() -> void:
	Camera.cam_returning.connect(hide_num_pad)

func _process(_delta: float) -> void:
	var cam := get_viewport().get_camera_3d()
	var target: Vector3 = %NumPadTarget.global_position
	%InputPivot.position = cam.unproject_position(target)

func correct_answer() -> void:
	print("you fuckin did it bud")

func enter_num(n: int) -> void:
	if attempt_pointer < 6:
		digits[attempt_pointer].texture = texture_dict[n]
		current_attempt = current_attempt + str(n)
		attempt_pointer = attempt_pointer + 1

func trigger_event() -> void:
	Camera.move_to_transform(get_cam_target())
	await Camera.cam_locked
	show_num_pad()

func show_num_pad() -> void:
	%NumPad.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	%NumPad.visible = true

func hide_num_pad() -> void:
	%NumPad.mouse_default_cursor_shape = Control.CURSOR_ARROW
	%NumPad.visible = false

##Signals##
func _on_texture_button_1_pressed() -> void:
	if visible: enter_num(1)
func _on_texture_button_2_pressed() -> void:
	if visible: enter_num(2)
func _on_texture_button_3_pressed() -> void:
	if visible: enter_num(3)
func _on_texture_button_4_pressed() -> void:
	if visible: enter_num(4)
func _on_texture_button_5_pressed() -> void:
	if visible: enter_num(5)
func _on_texture_button_6_pressed() -> void:
	if visible: enter_num(6)
func _on_texture_button_7_pressed() -> void:
	if visible: enter_num(7)
func _on_texture_button_8_pressed() -> void:
	if visible: enter_num(8)
func _on_texture_button_9_pressed() -> void:
	if visible: enter_num(9)
func _on_texture_button_0_pressed() -> void:
	if visible: enter_num(0)

func _on_texture_button_clear_pressed() -> void:
	current_attempt = ""
	attempt_pointer = 0
	for d in digits:
		d.texture = texture_dict[10]

func _on_texture_button_enter_pressed() -> void:
	if current_attempt == answer:
		correct_answer()
	else:
		print("well that aint it bud")
