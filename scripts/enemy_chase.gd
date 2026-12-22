extends State
class_name EnemyChase

var player: CharacterBody2D

@export var enemy: Node2D
@export var ray_cast_right: RayCast2D
@export var ray_cast_left: RayCast2D 
@export var animated_sprite: AnimatedSprite2D
@export var player_detected_sound: AudioStreamPlayer2D

const SPEED = 40


func Enter():
	player = get_tree().get_root().get_node("Game/Player")
	animated_sprite.play("chase")
	player_detected_sound.play()
	
	
func Physics_Update(delta: float) -> void:
	var direction = player.global_position - enemy.global_position
	
	var directionX = direction.normalized().x;
	
	var isPlayerOnTheLeft = directionX < 0;
	var isPlayerOnTheRight = directionX > 0;
	
	if isPlayerOnTheLeft and not animated_sprite.flip_h:
		animated_sprite.flip_h = true
	elif isPlayerOnTheRight and animated_sprite.flip_h:
			animated_sprite.flip_h = false
	
	if isPlayerOnTheRight and ray_cast_right.is_colliding():
		return # Cannot chase further
	if isPlayerOnTheLeft and ray_cast_left.is_colliding():
		return # Cannot chase further
	
	if (enemy):
		enemy.position.x += directionX * SPEED * delta
		

func _on_chase_zone_body_exited(body: Node2D) -> void:
	Transitioned.emit(self, "idle")
