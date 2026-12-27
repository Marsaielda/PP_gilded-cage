extends CharacterBody2D
const DEBUG_MODE = false
var SPEED = 10
const MOVE_SPEED = 10
const IDLE_SPEED = 10
const BRAKE = 15
const MAX_SPEED = 140
const START_POSITION = Vector2(-1133, 84)
signal flower_interaction
signal water_can_interaction
signal end_day
signal end_day_forever
var day_completed = false
var ate = false
var flowers_watered = 0
var in_flower = false
var holding_water_can = false
var in_water_can = false
var in_bench = false
var in_bookshelf = false
var in_bed = false
var watered_poison_flower = false
var dir_name = "down"
var fairy_shift
var fairy_move
var fairy_idle
var wings_shift
var wings_idle
var wings_move
var grounded = false
var fairy_body
var fairy_wings
var fairy_back
var fairy_front
var back_idle
var front_idle
var back_shift
var front_shift
var back_move
var front_move
var timeout = false
var started = false
var wings_shifted = false
var seated = false
var direction = Vector2(0.0,0.0)
signal empty_can
var front_dir = "down"
var animation_finished = true
var ending = false
var ended = false

func _ready() -> void:
	fairy_body = $body_parts/body
	fairy_wings = $body_parts/wings
	fairy_back = $body_parts/back_arms
	fairy_front = $body_parts/front_arms
	back_shift = load("res://SpriteFrames/shift_back.tres")
	back_idle = load("res://SpriteFrames/idle_back.tres")
	back_move = load("res://SpriteFrames/move_back.tres")
	front_shift = load("res://SpriteFrames/shift_front.tres")
	front_idle = load("res://SpriteFrames/idle_front.tres")
	front_move = load("res://SpriteFrames/move_front.tres")
	front_idle = load("res://SpriteFrames/idle_front.tres")
	fairy_shift = load("res://SpriteFrames/shift_fairy.tres")
	fairy_idle = load("res://SpriteFrames/idle_fairy.tres")
	fairy_move = load("res://SpriteFrames/move_fairy.tres")
	wings_shift = load("res://SpriteFrames/shift_wings.tres")
	wings_idle = load("res://SpriteFrames/idle_wings.tres")
	wings_move = load("res://SpriteFrames/move_wings.tres")
	fairy_body.set_sprite_frames(fairy_move)
	fairy_wings.set_sprite_frames(wings_move)
	fairy_back.set_sprite_frames(back_move)
	fairy_front.set_sprite_frames(front_move)
	fairy_body.play(dir_name)
	fairy_wings.play("default")
	fairy_front.play(dir_name)
	fairy_body.play(dir_name)
	$body_parts/front_arms.animation_finished.connect(_on_front_animation_finished)
	for i in get_tree().get_nodes_in_group("interactable"):
		if i.is_in_group("flower"):
			i.fairy_in_flower.connect(_on_fairy_in_flower)
			i.fairy_picked.connect(_on_fairy_picked)
			if i.name == "flower_poison":
				i.wrong_interaction.connect(_on_wrong_interaction)
				i.watered_poison.connect(_on_watered_poison)
			else:
				i.fairy_watered_flower.connect(_on_fairy_watered_flower)
				i.watered.connect(_on_watered)
		elif i.name == "water_can":
			i.fairy_in_water_can.connect(_on_fairy_in_water_can)
		elif i.name == "bench":
			i.fairy_in_bench.connect(_on_fairy_in_bench)
		elif i.name == "bookshelf":
			i.fairy_in_bookshelf.connect(_on_fairy_in_bookshelf)
		elif i.name == "bed":
			i.fairy_in_bed.connect(_on_fairy_in_bed)
	self.position = START_POSITION


func _process(delta: float) -> void:
	var interacted = Input.is_action_just_pressed("interact")
	if interacted:
		if ending:
			if in_bed and !holding_water_can:
				if ended:
					return
				_goodnight_forever()
			else:
				$thought.animate_bed()
		elif in_flower:
			print(holding_water_can)
			flower_interaction.emit(holding_water_can)
		elif in_water_can:
			pickup_water_can()

		elif in_bookshelf:
			print("Reading book")
		elif in_bench:
			if DEBUG_MODE and !seated:
				_goodnight()
			if flowers_watered < 3:
				if holding_water_can:
					$thought.animate_plant()
				else:
					$thought.animate_water_can()
			elif holding_water_can:
				$thought.animate_drop_can()
			elif !ate:
				$thought.animate_fruit()
			elif !seated:
				# All chores done, time to end the day
				_goodnight()
		else:
			if flowers_watered < 3:
				if holding_water_can:
					$thought.animate_plant()
				else:
					$thought.animate_water_can()
			elif holding_water_can:
				$thought.animate_drop_can()
			elif !ate:
				$thought.animate_fruit()
			else:
				$thought.animate_bench()
	if Engine.get_process_frames() % 20 == 0 and animation_finished:
		animate_character(direction)

func pickup_water_can() -> void:
	if !animation_finished or (flowers_watered == 3 and !holding_water_can and watered_poison_flower):
		return
	holding_water_can = !holding_water_can
	if holding_water_can:
		water_can_interaction.emit()
	seated = true
	velocity = Vector2(0,0)
	$body_parts/back_arms.visible = false
	$body_parts/body.visible = false
	fairy_wings.set_sprite_frames(wings_idle)
	fairy_front.set_sprite_frames(front_idle)
	fairy_wings.animation = "side"
	fairy_wings.frame = 0
	fairy_body.flip_h = true;
	fairy_wings.flip_h = true;
	fairy_front.flip_h = true;
	fairy_front.play("water_can_pickup_left",(1.0 if holding_water_can else -1.0),!holding_water_can)
	dir_name = "right"
	if holding_water_can:
		front_dir = "water_can_right"
	else:
		front_dir = "right"
	fairy_body.z_index = 3
	fairy_wings.z_index = 1
	fairy_front.z_index = 4
	animation_finished = false
	
func water_flower() -> void:
	if !animation_finished:
		return
	seated = true
	velocity = Vector2(0,0)
	$body_parts/back_arms.visible = false
	$body_parts/body.visible = false
	fairy_body.set_sprite_frames(fairy_idle)
	fairy_back.set_sprite_frames(back_idle)
	fairy_wings.set_sprite_frames(wings_idle)
	fairy_front.set_sprite_frames(front_idle)
	fairy_wings.animation = "side"
	fairy_wings.frame = 0
	fairy_body.flip_h = false;
	fairy_wings.flip_h = false;
	fairy_front.flip_h = false;
	fairy_front.play("watering",(1.0 if holding_water_can else -1.0),!holding_water_can)
	dir_name = "left"
	front_dir = "water_can_left"
	fairy_body.z_index = 3
	fairy_wings.z_index = 1
	fairy_front.z_index = 4
	animation_finished = false
	
func eat_fruit() -> void:
	if !animation_finished:
		return
	seated = true
	velocity = Vector2(0,0)
	$body_parts/back_arms.visible = false
	$body_parts/body.visible = false
	fairy_body.set_sprite_frames(fairy_idle)
	fairy_back.set_sprite_frames(back_idle)
	fairy_wings.set_sprite_frames(wings_idle)
	fairy_front.set_sprite_frames(front_idle)
	fairy_wings.animation = "side"
	fairy_wings.frame = 0
	fairy_body.flip_h = false;
	fairy_wings.flip_h = false;
	fairy_front.flip_h = false;
	fairy_front.play("eating_fruit")
	$eating.play()
	dir_name = "left"
	front_dir = "left"
	fairy_body.z_index = 3
	fairy_wings.z_index = 1
	fairy_front.z_index = 4
	animation_finished = false
	
func eat_poison() -> void:
	seated = true
	velocity = Vector2(0,0)
	$body_parts/back_arms.visible = false
	$body_parts/body.visible = false
	fairy_body.set_sprite_frames(fairy_idle)
	fairy_back.set_sprite_frames(back_idle)
	fairy_wings.set_sprite_frames(wings_idle)
	fairy_front.set_sprite_frames(front_idle)
	fairy_wings.animation = "side"
	fairy_wings.frame = 0
	fairy_front.play("eating_poison")
	$eating.play()
	dir_name = "right"
	front_dir = "right"
	fairy_body.z_index = 3
	fairy_wings.z_index = 1
	fairy_front.z_index = 4
	fairy_body.flip_h = true;
	fairy_wings.flip_h = true;
	fairy_front.flip_h = true;
	animation_finished = false
	
	

func _physics_process(delta: float) -> void:
	if seated:
		return
	direction = get_movement()
	move_and_slide()

func get_movement() -> Vector2:

	var direction_x = Input.get_axis("move_left","move_right")
	var direction_y = Input.get_axis("move_up","move_down")
	var local_direction = Vector2(direction_x,direction_y).normalized()
	if direction_x:
		velocity.x += local_direction.x * SPEED
		if velocity.x > MAX_SPEED:
			velocity.x = MAX_SPEED
		elif velocity.x < (-MAX_SPEED):
			velocity.x = (-MAX_SPEED)
	else:
		velocity.x = move_toward(velocity.x,0,BRAKE)
	if direction_y:
		velocity.y += local_direction.y * SPEED
		if velocity.y > MAX_SPEED:
			velocity.y = MAX_SPEED
		elif velocity.y < (-MAX_SPEED):
			velocity.y = (-MAX_SPEED)
	else:
		velocity.y = move_toward(velocity.y,0,BRAKE)
	return Vector2(direction_x,direction_y)

func animate_character(direction: Vector2) -> void:
	var body_parts = $body_parts


	#idea for arms is to make unique Sprite Frame for each relevant direction 
	#and change it when changing direction
	if direction.abs().x > 0.0 or direction.abs().y > 0.0:
		fairy_back.visible = true
		$Timer.stop()
		started = false

		body_parts.rotation_degrees = 0.0
		#Enter this part when the transition animation is finished
		if grounded:
			#Lower acceleration when moving from ground
			SPEED = IDLE_SPEED
			#Change sprites to transition between idle to moving
			fairy_body.set_sprite_frames(fairy_shift)
			fairy_wings.set_sprite_frames(wings_shift)
			fairy_back.set_sprite_frames(back_shift)
			fairy_front.set_sprite_frames(front_shift)
		else:
			SPEED = MOVE_SPEED
			#Change sprites to moving
			fairy_body.set_sprite_frames(fairy_move)
			fairy_wings.set_sprite_frames(wings_move)
			fairy_back.set_sprite_frames(back_move)
			fairy_front.set_sprite_frames(front_move)
		if direction.y > 0.0:
			dir_name = "down"
			front_dir = "down"
			fairy_body.play(dir_name)
			fairy_wings.play("default")
			fairy_back.play(dir_name)
			if holding_water_can:
				front_dir = "water_can_down"
			fairy_front.play(front_dir)
			#Changes in which order all nodes are shown, 
			#front arms are first, body second, back arms are third and wings are shown last
			fairy_body.z_index = 3
			fairy_wings.z_index = 1
			fairy_back.z_index = 2
			fairy_front.z_index = 4
		elif direction.y < 0.0:
			dir_name = "up"
			front_dir = "up"
			fairy_body.play(dir_name)
			fairy_wings.play("default")
			fairy_back.play(dir_name)
			if holding_water_can:
				front_dir = "water_can_up"
			fairy_front.play(front_dir)
			#Changes in which order all nodes are shown, 
			#wings are first, back arms second, body is third and front arms are shown last
			fairy_body.z_index = 2
			fairy_wings.z_index = 4
			fairy_back.z_index = 3
			fairy_front.z_index = 1
		elif direction.x < 0.0:
			#Slight rotation on all animated body parts when moving sideways
			body_parts.rotation_degrees = -4.0
			dir_name = "left"
			front_dir = "left"
			#No animation for back arms exist, so they are invisible here
			fairy_back.visible = false
			fairy_back.play(dir_name)
			if holding_water_can:
				front_dir = "water_can_left"
			fairy_front.play(front_dir)
			fairy_body.play(dir_name)
			fairy_body.flip_h = false
			fairy_wings.flip_h = false
			fairy_front.flip_h = false
			fairy_wings.play("side")
			#Changes in which order all nodes are shown, 
			#front arms are first, body is second and wings are shown last, back arms does not matter
			fairy_body.z_index = 3
			fairy_wings.z_index = 1
			fairy_front.z_index = 4
		elif direction.x > 0.0:
			#Slight rotation on all animated body parts when moving sideways
			body_parts.rotation_degrees = 4.0
			dir_name = "right"
			front_dir = "right"
			#No animation for back arms exist, so they are invisible here
			fairy_back.visible = false
			fairy_back.play(dir_name)
			fairy_body.play(dir_name)
			if holding_water_can:
				front_dir = "water_can_right"
			fairy_front.play(front_dir)
			#Flips animation since the original sprite is turned to the left
			fairy_body.flip_h = true;
			fairy_wings.flip_h = true;
			fairy_front.flip_h = true;
			fairy_wings.play("side")
			#Changes in which order all nodes are shown, 
			#front arms are first, body is second and wings are shown last, back arms does not matter
			fairy_body.z_index = 3
			fairy_wings.z_index = 1
			fairy_front.z_index = 4
		
	else:
		if !grounded:
			#When timer has stopped change animation to transition between moving to idle
			if timeout:
				body_parts.rotation_degrees = 0.0
				fairy_body.set_sprite_frames(fairy_shift)
				fairy_wings.set_sprite_frames(wings_shift)
				fairy_back.set_sprite_frames(back_shift)
				fairy_front.set_sprite_frames(front_shift)
				#Check which previous state the player character had (idle or moving) to know if we should reverse animation
				fairy_wings.play("default" if contains_default_dir(dir_name) else "side",(1.0 if grounded else -1.0),!grounded)
				started = false
				timeout = false

			if !started:
				#Starts a timer if player has not moved to stay a short moment in the air without moving
				$Timer.start()
				started = true
		
		#Enters this part when the transition animation is finished
		else:
			body_parts.rotation_degrees = 0.0
			fairy_body.set_sprite_frames(fairy_idle)
			fairy_wings.set_sprite_frames(wings_idle)
			fairy_front.set_sprite_frames(front_idle)
			fairy_back.set_sprite_frames(back_idle)
		if contains_default_dir(dir_name):
			fairy_back.play(dir_name,(1.0 if grounded else -1.0),!grounded)
		#Check which previous state the player character had (idle or moving) to know if we should reverse animation

		fairy_front.play(front_dir,(1.0 if grounded else -1.0),!grounded)
		fairy_body.play(dir_name,(1.0 if grounded else -1.0),!grounded)

#Function to use when checking if the direction of moevement has been vertical
func contains_default_dir(dir: String):
	return dir == "up" or dir == "down"

func _on_fairy_in_flower(body: Node2D, entered: bool) -> void:
	in_flower = entered
	if entered:
		print(body.name + " found")
	else:
		print(body.name + " left")


func _on_fairy_watered_flower() -> void:
	flowers_watered += 1
	water_flower()
	if flowers_watered == 3 and watered_poison_flower:
		empty_can.emit()


func _on_watered(watered: String) -> void:
	if !animation_finished:
		return
	if watered == "watered":
		$thought.animate_no_water_drop()
	elif watered == "no_can":
		$thought.animate_water_drop()
	else:
		if flowers_watered < 3:
			$thought.animate_plant()
		elif !ate:
			$thought.animate_fruit()
		else:
			$thought.animate_bench()

func _on_watered_poison() -> void:
	water_flower()
	fairy_body.flip_h = true;
	fairy_wings.flip_h = true;
	fairy_front.flip_h = true;
	watered_poison_flower = true

func _on_wrong_interaction() -> void:
	$thought.animate_question_mark()
	pass


func _on_fairy_picked(body: Node2D) -> void:
	if body.name == "flower_poison":
		print("Game over, fade to black")
		Music.fade_to_silence()
		eat_poison()
	else:
		ate = true
		eat_fruit()
		
func _on_fairy_in_bed(entered: bool) -> void:
	in_bed = entered
	if entered:
		print("Bed found")
	else:
		print("Bed left")
	


func _on_fairy_in_water_can(entered: bool) -> void:
	in_water_can = entered
	if entered:
		print("Water can found")
	else:
		print("Water can left")


func _on_fairy_in_bench(entered: bool) -> void:
	in_bench = entered
	if entered:
		print("Bench found")
	else:
		print("Bench left")


func _on_fairy_in_bookshelf(entered: bool) -> void:
	in_bookshelf = entered
	if entered:
		print("Bookshelf found")
	else:
		print("Bookshelf left")

#Signal connected to the body node, 
#toggles a value each time transition animation is finished to switch to the next state
func _on_body_animation_finished() -> void:
	grounded = !grounded

func _on_front_animation_finished() -> void:
	if $body_parts/front_arms.animation == "water_can_pickup_left":
		seated = false
		$body_parts/body.visible = true
		animation_finished = true
		if !holding_water_can:
			water_can_interaction.emit()
	elif $body_parts/front_arms.animation == "watering":
		seated = false
		$body_parts/body.visible = true
		animation_finished = true
		
	elif $body_parts/front_arms.animation == "eating_fruit":
		seated = false
		$body_parts/body.visible = true
		animation_finished = true
		
	elif $body_parts/front_arms.animation == "eating_poison":
		seated = false
		$body_parts/body.visible = true
		animation_finished = true
		ending = true

func _on_timer_timeout() -> void:
	timeout = true


func _goodnight() -> void:
	$Camera2D.enabled = false
	$"../bench/Camera2D".enabled = true
	seated = true
	velocity = Vector2(0,0)
	$body_parts.visible = false
	$shadow.visible = false
	$thought.visible = false
	end_day.emit()
	$"../bench/Camera2D/AnimationPlayer".play("zoom")
	
func _goodnight_forever() -> void:
	ended = true
	$Camera2D.enabled = false
	$"../house/bed/Camera2D".enabled = true
	seated = true
	velocity = Vector2(0,0)
	$body_parts.visible = false
	$shadow.visible = false
	$thought.visible = false
	end_day_forever.emit()


func _on_new_day() -> void:
	$"../bench/Camera2D/AnimationPlayer".play("RESET")
	$"../bench/Camera2D".enabled = false
	$Camera2D.enabled = true
	flowers_watered = 0
	watered_poison_flower = false
	ate = false
	animate_character(Vector2(0, 1))
	self.position = START_POSITION
	seated = false
	$body_parts.visible = true
	$shadow.visible = true
	$thought.visible = true
	
