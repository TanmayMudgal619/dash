extends Area2D


@onready var end_score_label = %EndScore

func _on_body_entered(body: Node2D) -> void:
	end_score_label.text = "You finished with" + str(GameManager.score) + " coins!!\nGame will restart in 2 seconds."
	end_score_label.visible = true
	GameManager.end()
