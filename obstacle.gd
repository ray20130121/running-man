# Obstacle.gd
extends Area2D

var move_speed := 600.0
@export var delete_offset := -3000.0
var is_stopped := false

func _ready():
	add_to_group("stoppable")

func _process(delta):
	if is_stopped:
		return

	position.x -= move_speed * delta

	if position.x < delete_offset:
		queue_free()

func stop():
	is_stopped = true
