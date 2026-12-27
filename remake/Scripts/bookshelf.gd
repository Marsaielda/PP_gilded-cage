extends Area2D
signal fairy_in_bookshelf


func _on_body_entered(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy is in " + self.name)
		fairy_in_bookshelf.emit(true)


func _on_body_exited(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy has left " + self.name)
		fairy_in_bookshelf.emit(false)
