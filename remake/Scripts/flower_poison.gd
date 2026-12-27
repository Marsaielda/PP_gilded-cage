extends Area2D
signal fairy_in_flower
signal fairy_picked
signal wrong_interaction
signal watered_poison
var in_fairy = false
var is_watered = false
var stage = 1
var has_fruit = false

func _ready() -> void:
	get_node("../../fairy").flower_interaction.connect(_on_flower_interaction)
	get_node("../../night").night.connect(_on_new_day)
	$body.play("neutral")

func _on_flower_interaction(holding_water_can: bool) -> void:
	if in_fairy:
		print("Fairy interacts with " + self.name)
		if holding_water_can:
			if !is_watered and stage == 1:
				print(self.name + " successfully watered")
				$water.play()
				$body.play("water")
				is_watered = true
				watered_poison.emit()
			elif !is_watered and stage == 2 and !has_fruit:
				print(self.name + " successfully watered")
				$water.play()
				$body.play("water_2")
				is_watered = true
				has_fruit = true
				watered_poison.emit()
			else:
				print(self.name + " is already watered")
				print(stage)
				wrong_interaction.emit()
		else:
			if has_fruit and stage == 2:
				print("Picked berry from " + self.name)
				$body.play("pick")
				has_fruit = false
				fairy_picked.emit(self)
			else:
				print("Watering can missing")
				wrong_interaction.emit()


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


func _on_new_day() -> void:
	if !stage == 2 and is_watered:
		stage = stage +1
	is_watered = false
