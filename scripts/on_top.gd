extends CanvasLayer

@onready var score_label = %ScoreLabel
@onready var weapon_arrow: Sprite2D = %WeaponArrow

@onready var ggl = %GGL
@onready var rgl = %RGL
@onready var pgl = %PGL

func _ready() -> void:
	GameManager.ggl = ggl
	GameManager.rgl = rgl
	GameManager.pgl = pgl

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("tab"):
		GameManager.currentWeapon = (GameManager.currentWeapon + 1) % 3
		weapon_arrow.global_position.x = (100 * GameManager.currentWeapon) + 86

func change_score(x: int):
	GameManager.score += x
	score_label.text = "Coins: " + str(GameManager.score)
