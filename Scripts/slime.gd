extends Node2D

var speed = 120
@onready var sprite: Sprite2D = $Sprite2D
@onready var cast_left: RayCast2D = $cast_left
@onready var cast_right: RayCast2D = $cast_right

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if cast_left.is_colliding() or cast_right.is_colliding():
		speed *= -1
	position.x += speed * delta
