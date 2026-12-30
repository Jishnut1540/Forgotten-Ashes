extends Area2D

const MAIN = "res://Scenes/main.tscn"
const LEVEL_1 = "res://Scenes/level_1.tscn"
const LEVEL_2 = "res://Scenes/level_2.tscn"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		var path = get_tree().current_scene.scene_file_path
		if path == MAIN:
			get_tree().call_deferred("change_scene_to_file",LEVEL_1)
		elif path == LEVEL_1:
			get_tree().call_deferred("change_scene_to_file",LEVEL_2)
