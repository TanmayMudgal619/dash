extends Node2D


const SPEED = 60

var player_body: Node2D = null # will hold players body object if it's in enemy range
var mood = "idle" # animation of slime
var direction = 1 # 1 means right, -1 means left
var attack_delay = 2 # in seconds
var spawning = true

@onready var left_ray = $left_ray
@onready var right_ray = $right_ray
@onready var sprite = $sprite

@export var attack_scene: PackedScene

func switch_mood_to(newMod: String):
	if mood != newMod:
		mood = newMod
		sprite.play(mood)
		if mood == "rage":
			$Timer.start()
		if mood == "idle":
			$Timer.stop()

func switch_direction(newDir: int):
	if direction != newDir:
		direction = newDir
		sprite.flip_h = !sprite.flip_h

func _ready():
	#sprite.play("birth")
	$Timer.timeout.connect(_on_timer_timeout)

func _on_timer_timeout():
	shoot()

func shoot(): 
	var attack = attack_scene.instantiate()
	attack.global_position = global_position
	
	if player_body:
		attack.direction = (player_body.global_position - global_position).normalized()
	
	get_tree().current_scene.add_child(attack)


func _process(delta: float)  -> void:
	if player_body != null:
		var player_x = int(player_body.global_position.x)
		var player_y = int(player_body.global_position.y)
		var slime_x = int(global_position.x)
		var slime_y = int(global_position.y)

		if player_x == slime_x:
			return

		if direction == -1:
			if player_x <= slime_x:
				switch_mood_to("rage")
			else:
				if mood == "rage":
					switch_direction(1)

		if direction == 1:
			if player_x >= slime_x:
				switch_mood_to("rage")
			else:
				if mood == "rage":
					switch_direction(-1)
	else:
		switch_mood_to("idle")

	if mood == "rage":
		if direction == -1:
			if left_ray.is_colliding():
				return
		if direction == 1:
			if right_ray.is_colliding():
				return	

	if left_ray.is_colliding():
		switch_direction(1)

	if right_ray.is_colliding():
		switch_direction(-1)

	position.x += SPEED * delta * direction


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_body = body


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_body = null
