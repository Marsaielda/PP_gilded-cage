extends Node2D

func _ready() -> void:
	$higher_z.visible = false
	$lower_z.visible = true

func _on_body_entered(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy is in " + self.name)
		$higher_z.visible = true
		$lower_z.visible = false
		$StaticBody2D/CollisionShape2D.rotation_degrees = 0
		$StaticBody2D/CollisionShape2D.position.y = 28



func _on_body_exited(body: Node2D) -> void:
	if body.name == "fairy":
		print("Fairy has left " + self.name)
		$higher_z.visible = false
		$lower_z.visible = true
		$StaticBody2D/CollisionShape2D.rotation_degrees = 180
		$StaticBody2D/CollisionShape2D.position.y = 10
