extends Node2D

class_name HPManager
@export var HP:int = 6
signal Ded
@onready var SET: Node = $SetA
@onready var DEL: Node = $DelA

signal Zero

func AddHP(num:int=1):
	for i in range(num):
		var addhp:Sprite2D
		addhp = preload("res://Sence/Component/Heath.tscn").instantiate()
		if SET.get_child_count() == 0:
			addhp.position = Vector2(position.x+16, position.y+16)
			IconInto(addhp)
		else:
			var lpos = SET.get_children()[-1].position
			addhp.position = Vector2(lpos.x+32, lpos.y)
			IconInto(addhp)

func Hit():
	if SET.get_child_count() == 0:
		emit_signal("Ded")
		return
	if is_instance_valid(SET.get_children()[-1]):
		DelHP(SET.get_children()[-1])
	HP = SET.get_child_count()
	if HP <= 0:
		Zero.emit()

func DelHP(i):
	if not is_instance_valid(i):
		return
	var willdel = i
	SET.remove_child(willdel)
	DEL.add_child(willdel)
	var ani:Tween = create_tween().set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_IN_OUT)
	ani.tween_property(willdel, "scale", Vector2(8,8), 0.8)
	await ani.tween_property(willdel, "scale", Vector2(0,0), 0.2).finished
	if is_instance_valid(willdel):
		willdel.queue_free()


func Sync():
	if SET.get_child_count() > 0:
		for i in SET.get_children():
			DelHP(i)
		await get_tree().create_timer(1.2).timeout
	for i in range(HP):
		AddHP()
		await get_tree().create_timer(0.1).timeout
	HP = SET.get_child_count()

func IconInto(addhp):
	addhp.scale = Vector2(0,0)
	SET.add_child(addhp)
	var ani:Tween = create_tween().set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_IN_OUT)
	ani.tween_property(addhp, "scale", Vector2(8,8), 0.8)
	ani.tween_property(addhp, "scale", Vector2(4,4), 0.2)
	HP = SET.get_child_count()

func _ready() -> void:
	Sync()
