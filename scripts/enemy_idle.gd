extends State
class_name SlimeIdle

@export var enemy: Node2D
@export var ray_cast_right: RayCast2D
@export var ray_cast_left: RayCast2D 
@export var animated_sprite: AnimatedSprite2D

var direction = 1
const SPEED = 30

func wander_left_and_right(delta: float) -> void:
		if ray_cast_right.is_colliding():
			direction = -1
			animated_sprite.flip_h = true
		if ray_cast_left.is_colliding():
			direction = 1
			animated_sprite.flip_h = false
		
		if (enemy):
			enemy.position.x += direction * SPEED * delta


func Enter() -> void:
	pass
	
func Physics_Update(delta: float) -> void:
	wander_left_and_right(delta) 
