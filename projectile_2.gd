extends CharacterBody2D

@export var SPEED = 100

var direction : float
var spawn_pos : Vector2
var spawnRot : float

@onready var timer = $Timer

func _ready():
	add_to_group("spell")
	global_position = spawn_pos + (0.5)*Vector2(0, -SPEED).rotated(-1 * (spawnRot - 90)*(2*3.14159)/360)
	global_rotation = spawnRot
	timer.start()

func _on_timer_timeout() -> void:
	queue_free()

func _on_area_2d_body_entered(body: Node2D) -> void:
	body.queue_free()
	if body.get_class() != "TileMapLayer":
		body.queue_free()
