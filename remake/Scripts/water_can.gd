extends Area2D
signal fairy_in_water_can
var without = false
var volume

func _ready() -> void:
	volume = "with_full"
	$Water_can.play("drop")
	get_node("../../fairy").water_can_interaction.connect(_on_water_can_interaction)
	get_node("../../fairy").empty_can.connect(_on_can_empty)
	get_node("../../night").night.connect(_on_new_day)
	
func _on_can_empty() -> void:
	volume = "with_empty"

func _on_body_entered(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy is in " + self.name)
		fairy_in_water_can.emit(true)


func _on_body_exited(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy has left " + self.name)
		fairy_in_water_can.emit(false)


func _on_water_can_interaction() -> void:
	if without:
		$putdown.play()
		$Water_can.play(volume)
		without = false
	else:
		$pickup.play()
		$Water_can.play("without")
		without = true


func _on_behind_body_entered(body: Node2D) -> void:
	if body.name == "fairy":
		$Water_can.z_index = 6


func _on_behind_body_exited(body: Node2D) -> void:
	if body.name == "fairy":
		$Water_can.z_index = 0
		
func _on_new_day() -> void:
	volume = "with_full"
	$Water_can.play("drop")
