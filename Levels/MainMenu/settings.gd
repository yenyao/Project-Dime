extends Control

func _on_back_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/MainMenu/MainMenu.tscn")
