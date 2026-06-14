extends Control

func _ready(): #on ready the pause menu has to be hidden manually
	hide()

func resume(): #after resuming game the menu is hidden and the paused state is lifted
	hide()
	get_tree().paused = false
	$Blur.play_backwards("blur") #just a fun little blur/unblur thingamajig

func pause(): #we show the pause menu and pause the 'pausable' aspects of the project
	show()
	get_tree().paused = true
	$Blur.play("blur")

func testEsc(): #check whether the next press of esc will resume or pause the game
	if Input.is_action_just_pressed("esc_press") and !get_tree().paused:
		pause()
	elif Input.is_action_just_pressed("esc_press") and get_tree().paused:
		resume()

func _on_continue_pressed() -> void:
	resume()
	pass


func _on_esc_options_pressed() -> void: #nothing here yet, same thing as with main menu options
	pass


func _on_exit_pressed() -> void:
	get_tree().paused = false #have to unpause before leaving or the whole thing crashes down
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	pass

func _process(_delta):
	testEsc()
