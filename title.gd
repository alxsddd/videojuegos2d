extends Control


func _on_button_pressed() -> void:
	# get_tree() obtiene el control principal del juego.
	# change_scene_to_file() carga una nueva escena.
	get_tree().change_scene_to_file("res://main.tscn")


func _on_button_2_pressed() -> void:
	pass # Replace with function body.

func _on_button_3_pressed():
	get_tree().quit()
