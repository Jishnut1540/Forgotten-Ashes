extends CharacterBody2D


var Speed = 100.0
var direction = 1

@onready var ray_cast_down_left: RayCast2D = $RayCastDownLeft
@onready var ray_cast_down_right: RayCast2D = $RayCastDownRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight


func _process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if !ray_cast_down_left.is_colliding() or (ray_cast_left.is_colliding() and ray_cast_left.get_collider() == $Player):
		direction = 1
	elif !ray_cast_down_right.is_colliding() or (ray_cast_right.is_colliding() and ray_cast_right.get_collider() == $Player):
		direction = -1
	
	velocity.x =  direction * Speed

	move_and_slide()
