extends Area2D
signal fairy_in_house


func _on_body_entered(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy is in " + self.name)
		fairy_in_house.emit(true)
		$walls.z_index = 6
		$water_can.z_index = 7


func _on_body_exited(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy has left " + self.name)
		fairy_in_house.emit(false)
		$walls.z_index = 0
		$water_can.z_index = 0
