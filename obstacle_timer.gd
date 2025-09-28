extends Timer

@export var obstacle_scene: PackedScene
@export var min_spawn_time: float = 3
@export var max_spawn_time: float = 5

func _ready():
	randomize()  # 初始化亂數種子，確保隨機不固定

func _on_obstacle_timer_timeout():
	# 檢查是否設定藍圖
	if not obstacle_scene:
		print("錯誤：您尚未在 Main 節點的 Inspector 中設定 Obstacle Scene！")
		return

	# 創造障礙物實例
	var obstacle = obstacle_scene.instantiate()
	
	# 設定障礙物初始位置
	var spawn_y = $Ground.position.y - 50
	var screen_width = get_viewport().size.x
	obstacle.position = Vector2(screen_width + 50, spawn_y)
	
	# 加入場景樹中
	add_child(obstacle)

	# 設定下一次隨機等待時間並啟動 Timer
	wait_time = randf_range(min_spawn_time, max_spawn_time)
	start()
