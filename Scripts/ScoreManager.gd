extends Node

signal scoreChange(newScore: int)

var _score: int = 0

func increaseScore() -> void:
	_score += 1
	scoreChange.emit(_score)

func decreaseScore() -> void:
	if _score > 0:
		_score -= 1
		scoreChange.emit(_score)

func getScore() -> int:
	return _score

func resetScore() -> void:
	# _score = 0
	# scoreChange.emit(_score)
	if _score > ScoreBoard.highestRecord:
		ScoreBoard.highestRecord = _score
	ScoreBoard.saveScore(_score)
