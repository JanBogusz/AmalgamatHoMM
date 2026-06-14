extends CharacterBody2D
@export var sprite: AnimatedSprite2D

const SPEED = 300.0
var grid: AStarGrid2D
var current_cell: Vector2i; var target_cell: Vector2i; var move_pts: Array
var cur_pt: int

var moving: bool: #defining state of movement
	set(v):
		moving = v; $PathPreviz.visible = not moving; set_physics_process(moving)

func setup(_grid: AStarGrid2D): #assimilating to an existing AStar grid on setup
	grid = _grid
	current_cell = pos_to_cell(global_position)
	target_cell = current_cell

func pos_to_cell(pos:Vector2): #returns a vector representing current position of the marker
	return pos / grid.cell_size

func _ready() -> void:
	moving = false
	%WarriorGirlSprite.play("idle_warrior")

func _input(event: InputEvent):
	if moving: return #check if in the middle of movement
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT: start_move() #
	elif event is InputEventMouseMotion:
		var target = Vector2i(pos_to_cell(event.position))
		if target != target_cell:
			move_pts = grid.get_point_path(current_cell, target) #create an array of moves needed to get from current_cell to target cell
			move_pts = (move_pts as Array).map(func (p): return p + grid.cell_size / 2.0)
			$PathPreviz.points = move_pts
			target_cell = target

func start_move():
	if move_pts.is_empty():  %WarriorGirlSprite.play("idle_warrior"); return
	cur_pt = 0; %WarriorGirlSprite.play("run_warrior"); moving = true

func _physics_process(_delta: float):
	if cur_pt == move_pts.size() - 1:
		velocity = Vector2.ZERO
		global_position = move_pts[-1]
		current_cell = pos_to_cell(global_position)
		$PathPreviz.points = []; moving = false
	else:
		var dir = (move_pts[cur_pt + 1] - move_pts[cur_pt]).normalized()
		velocity = dir * SPEED
		move_and_slide()
		if (move_pts[cur_pt + 1] - global_position).length() <4:
			current_cell = pos_to_cell(global_position)
			cur_pt += 1
