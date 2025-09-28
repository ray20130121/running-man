extends Node2D

# --- 變數 ---
@export var obstacle_scene: PackedScene

# 遊戲狀態變數
var score = 0
var is_game_over = false

# --- 節點引用 ---
@onready var score_label = $CanvasLayer/UI/ScoreLabel
@onready var obstacle_timer = $ObstacleTimer
@onready var player = $player
@onready var ground = $Ground
@onready var game_over_screen = $CanvasLayer/UI/GameOverScreen
@onready var retry_button = $CanvasLayer/UI/GameOverScreen/RetryButton  # 🔹 加回 RetryButton

# --- Godot 內建函式 ---
func _ready():
	game_over_screen.hide()
	player.hit.connect(game_over)

	# 連接 RetryButton 的 pressed 訊號
	retry_button.pressed.connect(_on_retry_button_pressed)

func _process(delta):
	if not is_game_over:
		score += 1
		score_label.text = "Score: " + str(score)

# --- 信號處理 ---
func _on_obstacle_timer_timeout():
	if not obstacle_scene:
		return

	var obstacle = obstacle_scene.instantiate()
	add_child(obstacle)

	var spawn_y = ground.position.y - 32
	var screen_width = get_viewport_rect().size.x
	obstacle.position = Vector2(screen_width + 100, spawn_y)

func _on_retry_button_pressed():
	get_tree().reload_current_scene()

# --- 自訂函式 ---
func game_over():
	if is_game_over:
		return

	print("遊戲結束！")
	is_game_over = true

	obstacle_timer.stop()
	get_tree().call_group("stoppable", "stop")

	game_over_screen.show()
