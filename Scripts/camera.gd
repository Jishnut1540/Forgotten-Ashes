extends Camera2D


@export var edge_margin := 80.0
@export var look_ahead := 120.0
@export var follow_speed := 8.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var mouse = get_viewport().get_mouse_position()
	var screen_size = get_viewport_rect().size
	var direction = Vector2.ZERO
	
	if mouse.x < edge_margin:
		direction.x = -1
	elif mouse.x > screen_size.x - edge_margin:
		direction.x = 1
	
	if mouse.y < edge_margin:
		direction.y = -1
	elif mouse.y > screen_size.y - edge_margin:
		direction.y = 1
	
	var target_offset := direction.normalized() * look_ahead
	offset = offset.lerp(target_offset, follow_speed * delta)
