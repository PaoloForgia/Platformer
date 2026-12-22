extends Node2D

@export var animation_tree: AnimationTree
@onready var player: CharacterBody2D = get_owner()



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	animation_tree.set("parameters/blend_position", player.velocity.normalized())
