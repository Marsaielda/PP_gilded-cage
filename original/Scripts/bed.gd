extends Node2D
signal fairy_in_bed
signal sleep

func _ready() -> void:
	$AnimatedSprite2D.play("default")
	get_node("../../fairy").end_day_forever.connect(_on_end_day_forever)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy is in " + self.name)
		fairy_in_bed.emit(true)


func _on_body_exited(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy is in " + self.name)
		fairy_in_bed.emit(false)

func _on_end_day_forever() -> void:
	$AnimatedSprite2D.play("sleep")
	sleep.emit()


func _on_animation_finished() -> void:
	if $AnimatedSprite2D.animation == "sleep":
		Music.stop()
