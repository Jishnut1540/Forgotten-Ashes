extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -400.0
var direction = Vector2.ZERO
var player = null
var hp = 2
var is_hurt = false
var is_dying = false
var is_attacking = false
@onready var fov: Area2D = $FOV
@onready var bat: CharacterBody2D = $"."
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var bat_hitzone: Area2D = $bat_hitzone
@onready var attack: Timer = $attack


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if player:
		direction.x = sign(player.global_position.x - global_position.x)
	else:
		direction.x = 0
	
	if player:
		direction.y = sign(player.global_position.y - global_position.y)
	else:
		direction.y = 0
		
	if not is_hurt and not is_dying:
		if direction.x == 0 and direction.y == 0:
				animated_sprite.play("idle")
		else:
			if direction.x > 0:
				animated_sprite.flip_h = true
			else:
				animated_sprite.flip_h = false
			animated_sprite.play("flying")
			
	if bat.hp <= 0: 
		is_dying = true
		animated_sprite.play("death")
	velocity.x  = direction.x * SPEED
	velocity.y = direction.y * SPEED

	move_and_slide()


func _on_fov_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		player = null
	else:
		player = body
	
func _on_fov_body_exited(body: Node2D) -> void:
	if body == player:
		player = null
		
func _on_bat_hitzone_area_entered(area: Area2D) -> void:
	if (area.is_in_group("player_attack_left") and player.animated_sprite.flip_h )or (area.is_in_group("player_attack_right") and not player.animated_sprite.flip_h ):
		var player := area.get_parent()
		if player.hit_this_swing:
			return
		is_hurt = true
		if not is_dying:
			animated_sprite.play("hit")
		player.hit_this_swing = true
		bat.hp -= 1
		
		
func _on_hit_animation_finished() -> void:
	if animated_sprite.animation == "hit":
		is_hurt = false
	elif animated_sprite.animation == "death":
		bat.queue_free()
	

func _on_bat_hitzone_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not is_attacking:
		is_attacking = true
		Global.health -= 1
		attack.start()
		
func _on_attack_timeout() -> void:
	if is_attacking:
		is_attacking = true
		Global.health -= 1
		attack.start()

func _on_bat_hitzone_area_exited(area: Area2D) -> void:
	is_attacking = false
