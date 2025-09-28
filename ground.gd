extends StaticBody2D

var scroll_speed = 200.0
const SPEED_ACCELERATION = 20.0  # 每秒加速幅度
const MAX_SPEED = 1000.0

var is_stopped = false

func _process(delta):
	if is_stopped:
		return

	# 速度隨時間加速，並限制最大值
	scroll_speed = min(scroll_speed + SPEED_ACCELERATION * delta, MAX_SPEED)

	# 地面移動
	position.x -= scroll_speed * delta

	# 位置重置（循環）
	if position.x < -1488:
		position.x += 1488 * 2

func stop():
	is_stopped = true
  
