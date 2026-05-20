extends Node2D
@onready var Baselayer: TileMapLayer = $BaseLayer
@export var map: TileMapLayer
var astar_grid: AStarGrid2D

const SOURCE_GRASS_TILES: int = 0

func _ready():
	astar_grid = AStarGrid2D.new()
	astar_grid.cell_size = map.tile_set.tile_size
	astar_grid.region = Rect2(Vector2.ZERO, ceil(get_viewport_rect().size / astar_grid.cell_size))
	astar_grid.update()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("mouseclick"):
		assert(event is InputEventMouseButton)
		var mouse_position: Vector2 = event.global_position
		print(mouse_position)
		var local_coords: Vector2i = Baselayer.local_to_map(Baselayer.to_local(mouse_position))
		var current_cell: Vector2i = Baselayer.get_cell_atlas_coords(local_coords)
		print(local_coords)
		if Baselayer.get_cell_source_id(local_coords) != -1:
			print("Tile exists")
			Baselayer.set_cell(local_coords,SOURCE_GRASS_TILES,current_cell, 1)
		else:
			print("Tile doesn't exist")
	pass
