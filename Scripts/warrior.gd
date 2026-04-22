extends AnimatedSprite2D
const speed = 300.0
@onready var animated_sprite = $Warrior
func _ready() -> void:
	play("idle_warrior")

func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("mouseclick")):
		assert(event is InputEventMouseButton)
		var global_pos: Vector2 = event.global_position
		print (global_pos)
		play("run_warrior")
	pass
