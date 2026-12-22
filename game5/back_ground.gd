
extends Node2D

@export var scroll_speed: float = 300.0

@onready var background1: Sprite2D = $Background1
@onready var background2: Sprite2D = $Background2

func _process(delta: float) -> void:
	var bg_width = background1.texture.get_width() * abs(background1.scale.x)

	background1.position.x -= scroll_speed * delta
	background2.position.x -= scroll_speed * delta

	if background1.position.x <= -bg_width / 2:
		background1.position.x = background2.position.x + bg_width

	if background2.position.x <= -bg_width / 2:
		background2.position.x = background1.position.x + bg_width
