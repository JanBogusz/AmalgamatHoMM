extends Control


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://node_2d.tscn")
	pass


func _on_options_pressed() -> void:
	print("Setting pressed")
	get_tree().change_scene_to_file("res://Scenes/options.tscn")
	pass


func _on_exit_pressed() -> void:
	get_tree().quit()
	pass
