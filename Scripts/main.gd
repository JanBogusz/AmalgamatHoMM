extends Node2D
@onready var Baselayer: TileMapLayer = $BaseLayer

const SOURCE_GRASS_TILES: int = 0



func _ready() -> void:
	var astargrid = AStarGrid2D.new()
	astargrid.size = Vector2i(10,8)
	astargrid.cell_size = Vector2i(32,32)
	astargrid.update()
	print(astargrid.get_id_path(
		Vector2i(0,0),
		Vector2i(3,4)
	))
	pass
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("mouseclick"):
		assert(event is InputEventMouseButton)
		var mouse_position: Vector2 = event.global_position
		print(mouse_position)
		var local_coords: Vector2i = Baselayer.local_to_map(Baselayer.to_local(mouse_position))
		var current_cell: Vector2i = Baselayer.get_cell_atlas_coords(local_coords)
		print(local_coords)
		Baselayer.set_cell(local_coords,SOURCE_GRASS_TILES,current_cell, 1)
	pass
