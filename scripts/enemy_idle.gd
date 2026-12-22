extends State
class_name EnemyIdle

@export var enemy: Node2D
@export var ray_cast_right: RayCast2D
@export var ray_cast_left: RayCast2D 
@export var animated_sprite: AnimatedSprite2D

var direction = 1
const SPEED = 20

func wander_left_and_right(delta: float) -> void:
	if ray_cast_right.is_colliding():
		direction = -1
	if ray_cast_left.is_colliding():
		direction = 1
		
	var isDirectionLeft = direction == -1;
	var isDirectionRight = direction == 1
	
	if isDirectionLeft and not animated_sprite.flip_h:
		animated_sprite.flip_h = true
	elif isDirectionRight and animated_sprite.flip_h:
		animated_sprite.flip_h = false
	
	if (enemy):
		enemy.position.x += direction * SPEED * delta


func Enter() -> void:
	pass
	print("Enter Idle")
	animated_sprite.play("idle")
	
func Physics_Update(delta: float) -> void:
	wander_left_and_right(delta) 
	


func _on_chase_zone_body_entered(body: Node2D) -> void:
	Transitioned.emit(self, "chase")
