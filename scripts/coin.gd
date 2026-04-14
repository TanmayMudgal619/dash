extends Area2D

@onready var audio = %CoinAudio
@onready var on_top = %OnTop

func _on_body_entered(body: Node2D) -> void:
	audio.play()
	on_top.change_score(1)
	queue_free()
