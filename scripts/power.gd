extends Area2D


var speed = 100
var direction: Vector2

func _process(delta):
	position += direction * speed * delta
	if direction != Vector2.ZERO:
		rotation = direction.angle()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('enemy'):
		body.queue_free()
		self.queue_free()
