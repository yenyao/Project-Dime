extends Node

const SAVEFILE = "user://dimeSaveFile.save"

var highestRecord: int = 0
var recordArray: Array[int]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	recordArray = loadScore()

func saveScore(newScore: int) -> void:
	var file = FileAccess.open(SAVEFILE, FileAccess.WRITE_READ)
	if file == null:
		return
	var newTopScores = updateTopScores(newScore, recordArray)
	file.store_string(JSON.stringify(newTopScores))
	file = null

func loadScore() -> Array[int]:
	var scores: Array[int]
	if not FileAccess.file_exists(SAVEFILE):
		return []
	var data = JSON.parse_string(FileAccess.get_file_as_string(SAVEFILE))
	if data is Array:
		for value in data:
			scores.append(int(value))
	return scores

func updateTopScores(score: int, topScores: Array[int]) -> Array[int]:
	topScores.append(score)
	topScores.sort()
	topScores.reverse()
	if topScores.size() > 10:
		topScores.resize(10)
	return topScores
