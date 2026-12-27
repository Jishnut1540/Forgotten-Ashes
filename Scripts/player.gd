extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -600.0
var dash_speed = 700.0
var double_jump_counter = 1
var last_direction = 1 
var air_dash = 1
var is_dashing = false
@onready var sprite: Sprite2D = $Sprite2D
@onready var dash: Timer = $dash


func _physics_process(delta: float) -> void:
	#gravity
	if is_dashing:
		velocity.y = 0
	elif not is_on_floor():
		velocity += get_gravity() * delta *1.25
	else:
		air_dash = 1
	#Jumps	
	if not is_dashing:
		if Input.is_action_just_pressed("jump"):
			if is_on_floor():
				velocity.y = JUMP_VELOCITY
				double_jump_counter = 1
				
			elif double_jump_counter == 1:
				velocity.y = JUMP_VELOCITY
				double_jump_counter = 0
			
	
	
	#Input directions
	if not is_dashing:
		var direction := Input.get_axis("move_left","move_right")
		if direction:
			velocity.x = direction * SPEED
			if direction > 0:
				sprite.flip_h = false
			else:
				sprite.flip_h = true
			last_direction = direction
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		
		if Input.is_action_just_pressed("dash"):
			if is_on_floor() or air_dash > 0:
				if not is_on_floor():
					air_dash = 0
				dash.start()
				is_dashing = true
				if direction:
					velocity.x = direction * dash_speed
				else:
					velocity.x = last_direction * dash_speed
		
	move_and_slide()


func _on_timer_timeout() -> void:
	is_dashing = false
