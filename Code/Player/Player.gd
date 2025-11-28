extends CharacterBody2D

class_name Player
@export var SPEED = 1000
@onready var rc: Sprite2D = $Sprite2D
var dt = 0.0
func _physics_process(delta: float) -> void:
	position.y = get_viewport_rect().size.y-32

func _process(delta: float) -> void:
	if Engine.time_scale == 1:
		dt = delta
	if Input.is_action_pressed("MoveLeft") and position.x >= rc.get_rect().size.x*scale.x/2:
		position.x = lerpf(position.x, position.x - SPEED * dt, 0.75)
	elif Input.is_action_pressed("MoveRight") and position.x+rc.get_rect().size.x*scale.x/2 <= get_viewport_rect().size.x:
		position.x = lerpf(position.x, position.x + SPEED * dt, 0.75)
