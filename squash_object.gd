# squash_object.gd
extends Node2D

@onready var sprite = $Sprite2D
var tween: Tween

# 【新增】一個變數來記錄遊戲是否已經結束
var is_game_over = false

# 每一幀都會執行
func _process(delta):
	# 【新增】如果遊戲結束了，就直接返回，不再偵測玩家的按鍵輸入
	if is_game_over:
		return

	# 檢查玩家是否「剛好按下」空白鍵 ("ui_accept" 預設綁定空白鍵)
	if Input.is_action_just_pressed("ui_accept"):
		play_squash_animation()

# 播放縮放動畫的函式
func play_squash_animation():
	if tween and tween.is_running():
		tween.kill()

	tween = create_tween()
	
	# 【優化】將動畫時間調整回比較明快的 0.1秒 + 0.9秒
	# 步驟 1: 在 0.1 秒內縮小
	tween.tween_property(sprite, "scale", Vector2(0.5, 0.5), 0.7)

	# 步驟 2: 接著在 0.9 秒內恢復原狀
	tween.tween_property(sprite, "scale", Vector2(1.0, 1.0), 0.9)

# 【新增】一個可以從 main.gd 呼叫的公開函式
func stop_actions():
	is_game_over = true


func _on_obstacle_timer_timeout() -> void:
	pass # Replace with function body.
