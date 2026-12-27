extends Control

func _on_start_pressed() -> void:
	queue_free()
	


func _on_credit_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/end_credit.tscn")


func _on_exit_pressed() -> void:
	get_tree().quit()
