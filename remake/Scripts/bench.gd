extends Area2D
signal fairy_in_bench


func _ready() -> void:
	$Bench.play("blue")
	get_node("../fairy").end_day.connect(_on_end_day)
	get_node("../night").night.connect(_on_new_day)
	$SittingFairy.visible = false


func _on_body_entered(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy is in " + self.name)
		fairy_in_bench.emit(true)


func _on_body_exited(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy has left " + self.name)
		fairy_in_bench.emit(false)


func _on_end_day() -> void:
	$SittingFairy.visible = true
	$Bench.z_index = 0
	$SittingFairy/Body.play("default")
	$SittingFairy/Wings.play("default")


func _on_new_day() -> void:
	$SittingFairy.visible = false


func _on_behind_body_entered(body: Node2D) -> void:
	if body.name == "fairy":
		$Bench.z_index = 10


func _on_behind_body_exited(body: Node2D) -> void:
	if body.name == "fairy":
		$Bench.z_index = 0
