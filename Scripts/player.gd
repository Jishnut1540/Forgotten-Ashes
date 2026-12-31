extends CharacterBody2D


const SPEED = 150.0
var speed = SPEED
var Sprint_speed = 300.0
const JUMP_VELOCITY = -600.0
var dash_speed = 500.0
var double_jump_counter = 1
var last_direction = 1 
var air_dash = 1
var is_dashing = false
var is_attacking = false
var hit_this_swing := false
var is_sprinting = false
#@onready var sprite: Sprite2D = $Sprite2D
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var dash: Timer = $dash
@onready var attack: Timer = $attack
@onready var attack_left: Area2D = $attack_left
@onready var attack_right: Area2D = $attack_right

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
			
	is_sprinting = Input.is_action_pressed("sprint")
	speed = Sprint_speed if is_sprinting else SPEED
	
	#Input directions
	if not is_dashing and not is_attacking:
		var direction := Input.get_axis("move_left","move_right")
		if direction:
			velocity.x = direction * speed
			if direction > 0:
				#sprite.flip_h = false
				animated_sprite.flip_h = false
			else:
				#sprite.flip_h = true
				animated_sprite.flip_h = true
			last_direction = direction
		else:
			velocity.x = move_toward(velocity.x, 0, speed)
		
		
		# dashing
		if Input.is_action_just_pressed("dash"):
			if is_on_floor() or air_dash > 0 :
				if not is_on_floor():
					air_dash = 0
				dash.start()
				is_dashing = true
				if direction:
					velocity.x = direction * dash_speed
				else:
					velocity.x = last_direction * dash_speed
		
		# attack
		if Input.is_action_just_pressed("attack"):
			velocity.x = 0
			is_attacking = true
			hit_this_swing = false
			if direction != 0:
				if direction > 0:
					attack_right.monitoring = true
					attack_left.monitoring = false
				elif direction < 0:
					attack_right.monitoring = false
					attack_left.monitoring = true
			else:
				if last_direction > 0:
					attack_right.monitoring = true
					attack_left.monitoring = false
				elif last_direction < 0:
					attack_right.monitoring = false
					attack_left.monitoring = true
			attack.start()
					
		# animation
		if not is_attacking:
			if not is_dashing:
				if not is_on_floor():
					animated_sprite.play("jump")
				elif direction != 0:
					if not is_sprinting:
						animated_sprite.play("walk")
					else:
						animated_sprite.play("run")
				else:
					animated_sprite.play("idle")
			else:
				animated_sprite.play("dash")
		else:
			animated_sprite.play("attack")
			
			
		if Global.health <= 0:
			get_tree().call_deferred("reload_current_scene")
			Global.health = 3
	move_and_slide()



func _on_attack_timeout() -> void:
	is_attacking = false
	attack_right.monitoring = false
	attack_left.monitoring = false
	

func _on_dash_timeout() -> void:
	is_dashing = false
