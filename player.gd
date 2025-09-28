# player.gd
extends CharacterBody2D

# --- 常數與變數 ---
const JUMP_VELOCITY = -600.0 # 您原本的跳躍力度
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# 【新增】遊戲狀態變數，用來判斷玩家是否已經死亡
var is_dead = false

# --- 節點引用 ---
# 取得 AnimatedSprite2D 節點，請確保您場景中的節點名稱與 "AnimatedSprite2D" 相同
@onready var animated_sprite = $AnimatedSprite2D
# 【新增】取得 CharacterBody2D 的碰撞形狀，以便在死亡時禁用它
@onready var collision_shape = $CollisionShape2D

# --- 自訂信號 ---
# 宣告一個 "hit" 信號，當碰到障礙物時，會發送此信號通知主場景
signal hit

# --- Godot 內建函式 ---

# 節點初次進入場景時執行一次
func _ready():
	# 遊戲一開始先顯示待機動畫
	animated_sprite.play("idle")

# 每個物理幀執行一次，用於處理物理相關的邏輯
func _physics_process(delta):
	# 【修改】如果玩家已經死亡，就停止執行所有移動和動畫邏輯
	if is_dead:
		return

	# 處理重力：如果不在地面上，就持續增加向下的速度
	if not is_on_floor():
		velocity.y += gravity * delta
		# 如果在空中（跳躍中），就切換到待機動畫（單張跳躍圖）
		if animated_sprite.animation != "idle":
			animated_sprite.play("idle")

	# 【修改】處理跳躍：增加 and not is_dead 條件，防止死亡後還能跳躍
	if Input.is_action_just_pressed("ui_accept") and is_on_floor() and not is_dead:
		velocity.y = JUMP_VELOCITY

	# 處理跑步動畫：如果在地面上，就播放跑步動畫
	if is_on_floor():
		if animated_sprite.animation != "run":
			animated_sprite.play("run")
		
	# 應用移動和滑動，這是 CharacterBody2D 的核心功能
	move_and_slide()

# --- 信號處理函式 ---

# 【修改】當碰撞發生時，執行新的死亡動畫邏輯，而不是直接隱藏
func _on_hitbox_area_entered(area):
	# 如果已經死亡，就直接返回，避免重複觸發
	if is_dead:
		return

	# 1. 將狀態標記為死亡
	is_dead = true
	
	# 2. 播放 "hurt" 動畫
	animated_sprite.play("hurt")
	
	# 3. 讓恐龍停止移動
	velocity = Vector2.ZERO
	
	# 4. 禁用物理碰撞形狀，讓恐龍不再受重力影響或與地面互動
	#    使用 set_deferred 是在物理幀中安全修改屬性的推薦作法
	collision_shape.set_deferred("disabled", true)

	# 5. 最後，發出 "hit" 信號，通知主場景遊戲結束
	hit.emit()
	
