extends AnimatableBody2D


@export var texture: AtlasTexture


func _ready():
	$Sprite2D.texture = texture
