extends Node

@export var score = 0

func add_point() -> void:
	score += 1
	print(score)
	
func reset_points() -> void:
	score = 0
