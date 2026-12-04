extends TextureButton

var type: int = 0
var circle
var blank
var pentagon
var triangle

func _ready() -> void:
	blank = load("res://images/shape_buttons/blank.png")
	triangle = load("res://images/shape_buttons/triangle.png")
	pentagon = load("res://images/shape_buttons/pentagon.png")
	circle = load("res://images/shape_buttons/circle.png")

func _process(delta: float) -> void:
	match type:
		0: texture_normal = blank
		1: texture_normal = triangle
		2: texture_normal = pentagon
		3: texture_normal = circle
		
func get_value() -> int:
	return type

func _on_pressed() -> void:
	type += 1
	if type > 3:
		type = 0
