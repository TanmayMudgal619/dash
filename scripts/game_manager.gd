extends Node

enum PowerUpType {
	GREEN = 0,
	PURPLE = 1,
	RED = 2
}

var score = 0

var currentWeapon : PowerUpType = PowerUpType.GREEN
var green = 0
var purple = 0
var red = 0

@export var firstPower: PackedScene = preload("res://scenes/first_power.tscn")
@export var secondPower: PackedScene = preload("res://scenes/second_power.tscn")
@export var thirdPower: PackedScene = preload("res://scenes/third_power.tscn")

func init():
	currentWeapon = PowerUpType.GREEN
	score = 0
	green = 0
	purple = 0
	red = 0
	clear_power_ups()

func restart():
	init()
	get_tree().reload_current_scene()

func end():
	await get_tree().create_timer(5.0).timeout
	restart()


func death(player: Node2D) -> bool:
	if player.name == "Player":
		player.get_node("CollisionShape2D").queue_free()
		slow_restart()
		return true
	return false

func slow_restart():
	Engine.time_scale = 0.5
	await get_tree().create_timer(1.0).timeout
	Engine.time_scale = 1
	restart()

func attack(global_position, player: AnimatedSprite2D, right_side: bool) -> bool:
	var power: Node
	var attacked = false
	var direction = 1
	if !right_side:
		direction = -1
	if currentWeapon == PowerUpType.GREEN && green > 0:
		power = firstPower.instantiate()
		power.global_position = global_position
		power.direction = Vector2(direction,0)
		attacked = true
	if currentWeapon == PowerUpType.RED && red > 0:
		power = secondPower.instantiate()
		power.global_position = global_position
		power.direction = Vector2(direction, 0)
		attacked = true
	if currentWeapon == PowerUpType.PURPLE && purple > 0:
		power = thirdPower.instantiate()
		power.global_position = global_position
		power.direction = Vector2(direction, 0)
		attacked = true
	if attacked:
		update_power_ups(currentWeapon, -1)
		player.play("attack")
		get_tree().current_scene.add_child(power)
	return attacked

var ggl: Label = null
var rgl: Label = null
var pgl: Label = null

func update_power_ups(type: PowerUpType, value: int):
	match type:
		GameManager.PowerUpType.GREEN:
			GameManager.green += value
			ggl.text = str("x", GameManager.green)
		GameManager.PowerUpType.PURPLE:
			GameManager.purple += value
			pgl.text = str("x", GameManager.purple)
		GameManager.PowerUpType.RED:
			GameManager.red += value
			rgl.text = str("x", GameManager.red)

func clear_power_ups():
	ggl.text = str("x", GameManager.green)
	rgl.text = str("x", GameManager.red)
	pgl.text = str("x", GameManager.purple)
