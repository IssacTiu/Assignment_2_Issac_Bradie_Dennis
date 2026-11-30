class_name Room
extends Node

@export var level_start: bool
@onready var dimensions = $RoomWalls.mesh.size

func _ready() -> void:
	if level_start: NavigationManager.current_room = self

func _process(_delta: float) -> void:
	if is_current_room():
		_show()
	else:
		_hide()

func _show() -> void:
	self.visible = true

func _hide() -> void:
	self.visible = false

func get_transform() -> Transform3D:
	return self.global_transform

func is_current_room() -> bool:
	return NavigationManager.current_room == self
