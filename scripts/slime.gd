extends Node2D

enum SlimeState {
	Idle,
	Chasing,
}

var current_state = SlimeState.Idle

@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hit_sound: AudioStreamPlayer2D = $HitSound


const SPEED = 60

var direction = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	# if ray_cast_right.is_colliding():
	# 	direction = -1
	# 	animated_sprite.flip_h = true
	# if ray_cast_left.is_colliding():
	# 	direction = 1
	# 	animated_sprite.flip_h = false
		
	# position.x += direction * SPEED * delta


func _on_killzone_body_entered(body: Node2D) -> void:
	hit_sound.play()
