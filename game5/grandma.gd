extends Actor

@onready var screen_size = get_viewport_rect().size

# 移動速度
@export var speed = 300.0
@export var vertical_speed = 200.0

# 移動方向
var direction_x = -1
var direction_y = 1


func _process(delta: float) -> void:

	# 左方向に移動
	position.x += direction_x * speed * delta

	# 上下にジグザグ移動
	position.y += direction_y * vertical_speed * delta

	# 上端で跳ね返る
	if position.y <= 0:
		direction_y = 1

	# 下端で跳ね返る
	elif position.y >= screen_size.y:
		direction_y = -1

	# 左端に到達したら消える
	if position.x <= 0:	
		queue_free()		

	# 右端で跳ね返る
	elif position.x >= screen_size.x:
		direction_x = -1
