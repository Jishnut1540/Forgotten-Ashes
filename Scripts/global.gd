extends Node

var health = 3
var is_attacking_left = false
var is_attacking_right = false
var last_health = 0

func _process(delta: float) -> void:
	if health != last_health:
		print(health)
	last_health = health
