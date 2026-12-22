extends CanvasLayer

@onready var score_label: Label = %ScoreLabel

func _on_game_manager_score_changed(score: int) -> void:
	score_label.text = str(score)
