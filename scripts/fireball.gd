extends AnimatedSprite2D


@export var speed: float = 100
var remaining_power = 0.5
var direction: Vector2

func _process(delta):
	scale = Vector2(remaining_power, remaining_power)
	position += direction * speed * delta
	if direction != Vector2.ZERO:
		rotation = direction.angle()


func _on_killzone_body_entered(body: Node2D) -> void:
	if body.name == "Player" or remaining_power <= 0:
		queue_free()
	remaining_power -= 0.05
	scale = Vector2(remaining_power, remaining_power)
