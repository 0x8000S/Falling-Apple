extends Node2D

class_name MessageManager
@export var MessageBoxI:PackedScene
@onready var Box: Node = $Box
@onready var Tip: AudioStreamPlayer = $Tip
@onready var Exit: Node = $Exit

func Rest():
	var count = 0
	var last = null
	for i:MessageBox in Box.get_children():
		if count == 0:
			if i.position.y != 0:
				var ani:Tween = create_tween().set_trans(Tween.TRANS_EXPO)
				await ani.tween_property(i, "position:y", 0, 0.4).finished
			last = i
		else:
			if i.position.y != last.position.y + i.size.y:
				var ani:Tween = create_tween().set_trans(Tween.TRANS_EXPO)
				await ani.tween_property(i, "position:y", last.position.y + i.size.y, 0.4).finished
			last = i
		count += 1
	

func RemoveMessageBox(re:MessageBox):
	Box.remove_child(re)
	Exit.add_child(re)
	var ani:Tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_IN_OUT)
	await ani.tween_property(re, "position:x", get_viewport_rect().size.x + re.size.x + 40, 1).finished
	re.queue_free()
	for i:MessageBox in Box.get_children():
		i.StopTimer()
	Rest()
	for i:MessageBox in Box.get_children():
		i.ContinueTimer()

func AddMessageBox(title="Title", context="这是一条测试信息"):
	var mi:MessageBox = MessageBoxI.instantiate()
	if Box.get_child_count() != 0:
		mi.position.y = Box.get_children()[-1].position.y + mi.size.y
	mi.position.x = get_viewport_rect().size.x + mi.size.x + 40
	Box.add_child(mi)
	mi.Init(title, context)
	var ani:Tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_IN_OUT)
	await ani.tween_property(mi, "position:x", get_viewport_rect().size.x-mi.size.x, 1).finished
	Tip.play()
	mi.TimeOut.connect(RemoveMessageBox)
	Rest()
