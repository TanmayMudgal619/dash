extends AnimatedSprite2D

@onready var sprite = $"."
@onready var explosion_audio = %ExplosionAudio

var player: Node2D = null

func _on_killzone_body_entered(body: Node2D) -> void:
	player = body
	sprite.play("ignite")
	explosion_audio.play()

func _on_frame_changed() -> void:
	if sprite.animation == "ignite" and sprite.frame == 3:
		GameManager.death(player)
