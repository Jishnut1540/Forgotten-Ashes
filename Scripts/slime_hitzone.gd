extends Area2D

@onready var hit_time: Timer = $hit_time
var is_hitting = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

@onready var slime: CharacterBody2D = $".."

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:

	if body.is_in_group("player") and not is_hitting:
		hit_time.start()
		Global.health -= 1
		print(Global.health)
		is_hitting = true


func _on_hit_time_timeout() -> void:
	if is_hitting:
		Global.health -= 1
		print(Global.health)
		hit_time.start()

func _on_body_exited(body: Node2D) -> void:
	is_hitting = false
	hit_time.stop()


func _on_area_entered(area: Area2D) -> void:
	var player := area.get_parent()
	if (area.is_in_group("player_attack_left") and player.animated_sprite.flip_h )or (area.is_in_group("player_attack_right") and not player.animated_sprite.flip_h):
		
		if player.hit_this_swing:
			return

		player.hit_this_swing = true
		slime.hp -= 1
		if slime.hp <= 0: 
			slime.queue_free()
		print("damage ", slime.hp)
