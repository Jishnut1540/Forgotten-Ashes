extends CharacterBody2D


var Speed = 100.0
var direction = 1
var left_collider 
var right_collider

@onready var ray_cast_down_left: RayCast2D = $RayCastDownLeft
@onready var ray_cast_down_right: RayCast2D = $RayCastDownRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight

func is_wall(ray: RayCast2D) -> bool:
	if not ray.is_colliding():
		return false
	var collider := ray.get_collider()
	return not (collider is Node and collider.is_in_group("player"))

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if not ray_cast_down_left.is_colliding() or is_wall(ray_cast_left):
		direction = 1
	elif not ray_cast_down_right.is_colliding() or is_wall(ray_cast_right):
		direction = -1
	
	velocity.x =  direction * Speed

	move_and_slide()
