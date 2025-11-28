extends Control

class_name CardManager
@export var Cards:Array[PackedScene]
@export var GM:GameManager
@export var BF:BuffManarger
var lsp = null

func _ready() -> void:
	BF.TimeOut.connect(TimeOut)

func PickCard() -> BaseCard:
	return Cards.pick_random().instantiate()

func TimeOut(ef:Global.Effect):
	match ef:
		Global.Effect.SnowFieldTime:
			Engine.time_scale = 1
		Global.Effect.GoldenAppleTrust:
			Global.hasGoldenAppleTrust = false

func Add():
	var ani:Tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
	ani.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	var c = PickCard()
	if get_child_count() == 0:
		add_child(c)
		c.Click.connect(CardOut)
		var end = Vector2(10,100)
		lsp = end
		ani.tween_property(c, "position", end, 0.6)
	else:
		add_child(c)
		c.Click.connect(CardOut)
		var end = Vector2(lsp.x+c.size.x+40, 100)
		lsp = end
		ani.tween_property(c, "position", end, 0.6)

func EffectAnalyzer(ef:Global.Effect):
	match ef:
		Global.Effect.Width:
			GM.p.scale.x += 1
		Global.Effect.GoldenSpeed:
			Global.AppleAccelerationFactor = clamp(Global.AppleAccelerationFactor+10, 0, 100)
		Global.Effect.GoldenAppleWeightAdd:
			GM.AG.AppleDict[Global.Apples.GoldenApples] += 5
		Global.Effect.SlimeShoes:
			Global.slime_shoes += 6
		Global.Effect.SnowFieldTime:
			BF.AddQueue(Global.Effect.SnowFieldTime)
			Engine.time_scale = 0.5
		Global.Effect.GoldenAppleTrust:
			BF.AddQueue(Global.Effect.GoldenAppleTrust)
			Global.hasGoldenAppleTrust = true
		Global.Effect.Healing:
			GM.HPM.AddHP(2)
func CardOut(whcih:BaseCard):
	get_tree().paused = false
	var ani = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_IN)
	ani.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	EffectAnalyzer(whcih.Effect)
	for i:BaseCard in get_children():
		if i == whcih:
			ani.parallel().tween_property(i, "position:y", -250, 0.6)
		else:
			ani.parallel().tween_property(i, "position:y", 900, 0.6)
	await ani.finished
	
	for i in get_children():
		i.queue_free()
