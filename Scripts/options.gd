extends Control


func _on_opt_1_pressed() -> void:
	print("Nothing happened...")
	pass


func _on_opt_2_pressed() -> void:
	print("But nothing happened... again...")
	pass


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	pass
