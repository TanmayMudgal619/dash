extends Area2D

@export var texture: AtlasTexture
@export var type: GameManager.PowerUpType

func _ready():
	$Sprite2D.texture = texture


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		GameManager.update_power_ups(type, 1)
		queue_free()
