extends CharacterBody2D


var Speed = 65.0
var left_collider 
var right_collider
var hp = 3
# -1 for left and 1 for right
@export var direction := 1


@onready var ray_cast_down_left: RayCast2D = $RayCastDownLeft
@onready var ray_cast_down_right: RayCast2D = $RayCastDownRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var sprite: Sprite2D = $Sprite2D
@onready var hit_box: CollisionShape2D = $hitzone/hit_box
@onready var hitzone: Area2D = $hitzone
@onready var slime: CharacterBody2D = $"."


func _ready() -> void:
	sprite.flip_h = direction > 0


func is_wall(ray: RayCast2D) -> bool:
	if not ray.is_colliding():
		return false
	var collider := ray.get_collider()
	return not (collider is Node and collider.is_in_group("player"))

func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	if direction < 0 and (not ray_cast_down_left.is_colliding() or is_wall(ray_cast_left)) :
		direction = 1
		sprite.flip_h = true
	elif direction > 0 and (not ray_cast_down_right.is_colliding() or is_wall(ray_cast_right)) :
		direction = -1
		sprite.flip_h = false
	
	velocity.x =  direction * Speed
	

	move_and_slide()
