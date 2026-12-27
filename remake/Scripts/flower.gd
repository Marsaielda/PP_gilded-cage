extends Area2D
signal fairy_in_flower
signal fairy_watered_flower
signal fairy_picked
signal watered
var in_fairy = false
var is_watered = false
var is_picked = false
static var flowers = 0
var stage

func _ready() -> void:
	$pling.emitting = false
	get_node("../fairy").flower_interaction.connect(_on_flower_interaction)
	get_node("../night").night.connect(_on_new_day)
	stage = flowers
	flowers = (flowers+1)%3
	$body.play("day" + str(stage))
	$dirt.play("dry")
	print(self.name + " is has stage " + str(stage))

func _on_flower_interaction(holding_water_can: bool) -> void:
	if in_fairy:
		print("Fairy interacts with " + self.name)
		if holding_water_can:
			if !is_watered:
				print(self.name + " successfully watered")
				$water.play()
				$body.play("day"+ str(stage) +"_watered")
				$dirt.play("wet")
				is_watered = true
				fairy_watered_flower.emit()
			else:
				print(self.name + " is already watered")
				watered.emit("watered")
		else:
			if is_watered:
				if !is_picked && (stage == 2):
					print("Picked berry from " + self.name)
					$body.play("picked")
					is_picked = true
					fairy_picked.emit(self)
					$pling.emitting = false
				else:
					print(self.name + " has no berry")
					watered.emit("no_berry")
			else:
				print("Watering can missing")
				watered.emit("no_can")


func _on_new_day() -> void:
	stage = (stage+1)%3
	$body.play("day" + str(stage))
	$dirt.play("dry")
	print(self.name + " is has stage " + str(stage))
	is_watered = false
	is_picked = false


func _on_body_entered(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy is in " + self.name)
		in_fairy = true
		fairy_in_flower.emit(self, true)


func _on_body_exited(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy has left " + self.name)
		in_fairy = false
		fairy_in_flower.emit(self, false)


func _on_behind_body_entered(body: Node2D) -> void:
	if body.name == "fairy":
		$dirt.z_index = 5
		$body.z_index = 6


func _on_behind_body_exited(body: Node2D) -> void:
	if body.name == "fairy":
		$dirt.z_index = -1
		$body.z_index = 0


func _on_body_animation_finished() -> void:
	if stage == 2 and is_watered and !is_picked:
		#$pling.emitting = true
		pass
		
