extends Control

@export var CountText:Label
@export var AG:AppleGenerator

var Count = 0


func _ready() -> void:
	AG.Picked.connect(PickedApple)

func PickedApple(apple:Apple):
	match apple.Tag:
		"A":
			Count += 1
		"G":
			Count += 2
	UpdataDate()

func UpdataDate():
	if Count >= 10:
		ShowAni()
		Count = 0
		Global.HoneyCount += 1
	CountText.text = "蜂蜜收集: %d/10" % Count


func ShowAni():
	var HoneyIcon = $TextureRect
	var ani:Tween = create_tween().set_trans(Tween.TRANS_SPRING).parallel()
	HoneyIcon.scale = Vector2(0, 0)
	HoneyIcon.visible = true
	ani.parallel().tween_property(HoneyIcon, "scale", Vector2(16, 16), 0.6)
	$GetIt.play()
	ani.parallel().tween_property(HoneyIcon, "rotation_degrees", 360, 0.2)
	await get_tree().create_timer(0.7).timeout
	ani = create_tween().set_trans(Tween.TRANS_SPRING).parallel()
	await ani.tween_property(HoneyIcon, "scale", Vector2(0, 0), 0.2).finished
	HoneyIcon.rotation_degrees = 0
	HoneyIcon.visible = false
