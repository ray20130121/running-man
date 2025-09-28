extends Node2D

@export var obstacle_scene: PackedScene
@export var base_speed := 700.0        # 初始速度
@export var speed_increment := 200.0   # 每次生成後增加的速度
@export var max_speed := 99999.0

var current_speed := 0.0
@onready var timer: Timer = $ObstacleTimer

func _ready():
	current_speed = base_speed
	timer.timeout.connect(_on_spawn_timeout)
	timer.start()

func _on_spawn_timeout():
	if not obstacle_scene:
		print("⚠️ 沒有設定 obstacle_scene")
		return

	var obstacle = obstacle_scene.instantiate()
	get_parent().add_child(obstacle)

	# 生成在 Spawner 的位置
	obstacle.global_position = global_position
	print("✅ 生成障礙物於:", global_position)

	# 設定速度（覆蓋 Obstacle.gd 的 move_speed）
	obstacle.move_speed = current_speed

	# 每次生成後加速
	current_speed = min(current_speed + speed_increment, max_speed)
	print("🚀 當前障礙物速度 =", current_speed)
