extends Area2D

class_name Apple
const SPEED = 100.0
const JUMP_VELOCITY = -400.0
var Points = Global.ApplePoints
var Tag = "A"
var Pick = false
var Fall = false
var LevelPlus:float = 0
signal Out(apple:Apple)
signal PickApple(apple:Apple)

func _physics_process(delta: float) -> void:
	if position.y-20 >= get_viewport_rect().size.y and Fall == false:
		if Global.slime_shoes > 0:
			var ani:Tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
			Global.slime_shoes -= 1
			await ani.tween_property(self, "position:y", position.y-300, 1).finished
			return
		Fall = true
		Out.emit(self)
		$CollisionShape2D.disabled = true
		$Sprite2D.visible = false
		$CPUParticles2D.visible = true
		$CPUParticles2D.emitting = true
		await get_tree().create_timer(4.2).timeout
		queue_free()
	else:
		if Pick == false:
			position.y += (200 - Global.AppleAccelerationFactor + 0.1 * position.y + LevelPlus * 20)  * delta


func Free() -> void:
	pass


func FallObject(body: Node2D) -> void:
	if body.is_in_group("Player") and Pick == false:
		PickApple.emit(self)
		position.y -= 20
		var ani:Tween = create_tween().set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN_OUT)
		ani.tween_property(self, "scale", Vector2(5,5), 0.08)
		ani.tween_property(self, "scale", Vector2(0,0), 0.8)
		$AudioStreamPlayer.play()
		Pick = true
		await get_tree().create_timer(4.2).timeout
		queue_free()
