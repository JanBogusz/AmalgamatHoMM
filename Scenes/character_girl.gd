extends CharacterBody2D

const TILE_SIZE: Vector2 = Vector2(16,16)

func _physics_process(delta: float) -> void:
	global_position = get_global_mouse_position().snapped(TILE_SIZE) + TILE_SIZE/2.0
	
