extends Area2D

@export var texture: AtlasTexture
@export var type: GameManager.PowerUpType

@onready var powerup_audio = %PowerUpAudio

func _ready():
	$Sprite2D.texture = texture


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		GameManager.update_power_ups(type, 1)
		powerup_audio.play()
		queue_free()
