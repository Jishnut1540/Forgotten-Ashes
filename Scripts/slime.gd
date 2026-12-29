extends CharacterBody2D


var Speed = 100.0
var left_collider 
var right_collider
var direction = 0
var hp = 3

@onready var ray_cast_down_left: RayCast2D = $RayCastDownLeft
@onready var ray_cast_down_right: RayCast2D = $RayCastDownRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var sprite: Sprite2D = $Sprite2D
@onready var hit_box: CollisionShape2D = $hitzone/hit_box
@onready var hitzone: Area2D = $hitzone
@onready var slime: CharacterBody2D = $"."





func is_wall(ray: RayCast2D) -> bool:
	if not ray.is_colliding():
		return false
	var collider := ray.get_collider()
	return not (collider is Node and collider.is_in_group("player"))

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if sprite.flip_h == true:
		direction = 1
	else:
		direction = -1
	if not is_on_floor():
		velocity += get_gravity() * delta
	if not ray_cast_down_left.is_colliding() or is_wall(ray_cast_left):
		direction = 1
		sprite.flip_h = true
	elif not ray_cast_down_right.is_colliding() or is_wall(ray_cast_right):
		direction = -1
		sprite.flip_h = false
	velocity.x =  direction * Speed
	

	move_and_slide()
