extends Node

@onready var score_label: Label = %ScoreLabel

signal score_changed(score)

var score = 0

func add_point() -> void:
	score += 1
	score_changed.emit(score)
	
func reset_points() -> void:
	score = 0
