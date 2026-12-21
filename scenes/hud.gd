extends CanvasLayer

@onready var score_label: Label = %ScoreLabel
@onready var you_died_label: Label = %YouDiedLabel

func _on_game_manager_score_changed(score: int) -> void:
	score_label.text = str(score)
