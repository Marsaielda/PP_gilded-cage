extends Node2D
var bubble_info = ""
var animation_finished = true

func _ready() -> void:
	$info.visible = false
	$bubble.visible = false


func _on_bubble_animation_finished() -> void:
	$info.visible = true
	$info.play(bubble_info)
	$bubble_timer.start(1.0)


func animate_fruit() -> void:
	if !animation_finished:
		return
	animation_finished = false
	$bubble.visible = true
	$bubble.play("default")
	$pop.play()
	bubble_info = "fruit"


func animate_water_drop() -> void:
	if !animation_finished:
		return
	animation_finished = false
	$bubble.visible = true
	$bubble.play("default")
	$pop.play()
	bubble_info = "water_drop"
	
func animate_water_can() -> void:
	if !animation_finished:
		return
	animation_finished = false
	$bubble.visible = true
	$bubble.play("default")
	$pop.play()
	bubble_info = "water_can"
	
func animate_bed() -> void:
	if !animation_finished:
		return
	animation_finished = false
	$bubble.visible = true
	$bubble.play("default")
	$pop.play()
	bubble_info = "bed"

func animate_no_water_drop() -> void:
	if !animation_finished:
		return
	animation_finished = false
	$bubble.visible = true
	$bubble.play("default")
	$pop.play()
	bubble_info = "no_water_drop"

func animate_question_mark() -> void:
	if !animation_finished:
		return
	animation_finished = false
	$bubble.visible = true
	$bubble.play("default")
	$pop.play()
	bubble_info = "question_mark"


func animate_bench() -> void:
	if !animation_finished:
		return
	animation_finished = false
	$bubble.visible = true
	$bubble.play("default")
	$pop.play()
	bubble_info = "bench"


func animate_plant() -> void:
	if !animation_finished:
		return
	animation_finished = false
	$bubble.visible = true
	$bubble.play("default")
	$pop.play()
	bubble_info = "plant"


func animate_drop_can() -> void:
	if !animation_finished:
		return
	animation_finished = false
	$bubble.visible = true
	$bubble.play("default")
	$pop.play()
	bubble_info = "drop_can"


func _on_timer_timeout() -> void:
	$info.visible = false
	$bubble.visible = false
	animation_finished = true
