extends Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ScoreManager.scoreChange.connect(_on_score_change)
	_on_score_change(ScoreManager.getScore())

func _on_score_change(newScore: int) -> void:
	text = str(newScore)
