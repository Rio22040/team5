extends World

@onready var screen_size = get_viewport_rect().size

# grandmaシーンを読み込む
var grandma_scene = preload("res://grandma.tscn")

# 出現時間の管理
var random_timer: float = 0.0
var next_spawn_time: float = 0.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	next_spawn_time = randf_range(3.0, 8.0)


# Called every frame.
func _process(delta: float) -> void:

	# grandmaの出現タイミングを管理
	random_timer += delta

	if random_timer >= next_spawn_time:

		random_timer = 0.0
		next_spawn_time = randf_range(3.0, 8.0)

		# grandmaを生成
		var grandma = grandma_scene.instantiate()

		# 画面右端のランダムなY座標に配置
		grandma.position = Vector2(
			screen_size.x,
			randf_range(0.0, screen_size.y)
		)

		# myworldの子ノードとして追加
		add_child(grandma)
