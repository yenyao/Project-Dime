extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_hide_popup_panel()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/TestLevel/test_level_scene_JS.tscn")


func _on_settings_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/MainMenu/Settings.tscn")


func _on_quit_btn_pressed() -> void:
	_show_popup_panel()


func _on_yes_btn_pressed() -> void:
	_show_popup_panel()
	get_tree().quit()


func _on_no_btn_pressed() -> void:
	_hide_popup_panel()
	
func _hide_popup_panel() -> void:
		$QuitPopupContainer.visible = false

func _show_popup_panel() -> void:
		$QuitPopupContainer.visible = true
