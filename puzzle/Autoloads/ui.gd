extends Control

func _physics_process(_delta: float) -> void:
	for ui in get_children():
		ui.set_process_input(is_visible_in_tree())

func level_complete() -> void:
	if %LevelCompleteScreen.visible == false:
		%LevelCompleteScreen.visible = true

func _on_start_pressed() -> void:
	%MainMenu.visible = false

func _on_controls_pressed() -> void:
	%ControlsLabel.visible = !%ControlsLabel.visible

func _on_credits_pressed() -> void:
	%CreditLabel.visible = !%CreditLabel.visible

func _on_continue_pressed() -> void:
	get_tree().quit()
	#get_tree().change_scene_to_file("insertFilePathHere")

func _on_exit_pressed() -> void:
	get_tree().quit()
