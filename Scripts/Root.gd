extends Node2D
@export var map: TileMapLayer
var astar_grid: AStarGrid2D

const SOURCE_GRASS_TILES: int = 0

func _ready():
	astar_grid = AStarGrid2D.new()
	astar_grid.default_compute_heuristic = AStarGrid2D.HEURISTIC_MANHATTAN
	astar_grid.default_estimate_heuristic = AStarGrid2D.HEURISTIC_MANHATTAN
	astar_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	astar_grid.cell_size = map.tile_set.tile_size*2
	astar_grid.region = Rect2(Vector2.ZERO, ceil(get_viewport_rect().size / astar_grid.cell_size))
	astar_grid.update()
	
	for id in map.get_used_cells():
		var data = map.get_cell_tile_data(id)
		if data and data.get_custom_data('obstacle'):
			astar_grid.set_point_solid(id)
	%GridDisplay.grid = astar_grid
	%Character_girl.setup(astar_grid)

func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("mouseclick")):
		assert(event is InputEventMouseButton)
	if (event.is_action_pressed("esc_press")):
		assert(event is InputEventKey)
		print("escape key was pressed")
	pass
