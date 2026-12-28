extends Node

@onready var scoreList: VBoxContainer = $ScoreListContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var scores: Array[int] = ScoreBoard.loadScore()
	var labels = scoreList.get_children()
	for i in range(labels.size()):
		if i < scores.size():
			labels[i].text = "%d. %d" % [i + 1, scores[i]]
		else:
			labels[i].text = "%d. ---" % [i + 1]
		
func _on_back_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/MainMenu/MainMenu.tscn")
