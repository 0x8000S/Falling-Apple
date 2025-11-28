extends Node

class_name BuffManarger
var buff:Dictionary[Global.Effect, Timer] = {}
signal TimeOut(ef:Global.Effect)
@onready var lines: VBoxContainer = $Lines
@export var BuffSlots:PackedScene



func AddQueue(ef:Global.Effect):
	if buff.has(ef):
		var left_time = buff[ef].time_left
		buff[ef].stop()
		var new_time = left_time + Global.EffectTimes[ef]
		buff[ef].wait_time = new_time
		buff[ef].start()
	else:
		var t:Timer = Timer.new()
		t.wait_time = Global.EffectTimes[ef]
		t.autostart = false
		buff[ef] = t
		t.timeout.connect(TimeOutPro.bind(t))
		add_child(t)
		t.start()
	for i in lines.get_children():
		i.free()
	for i in buff.keys():
		var eslt:BuffSlot = BuffSlots.instantiate()
		lines.add_child(eslt)
		eslt.Init(i)
		eslt.ChangeLifeTime("%ds" % buff[i].time_left)

func TimeOutPro(t:Timer):
	for item in buff.keys():
		if buff[item] == t:
			var ret = item
			buff.erase(item)
			t.queue_free()
			TimeOut.emit(ret)
			for i:BuffSlot in lines.get_children():
				if i.Effect == ret:
					i.queue_free()
			return ret

#func _ready() -> void:
	#AddQueue(Global.Effect.SlimeShoes)
	#AddQueue(Global.Effect.SlimeShoes)
	#

func _physics_process(delta: float) -> void:
	if lines.get_child_count() != 0:
		for i:BuffSlot in lines.get_children():
			if buff.has(i.Effect):
				i.ChangeLifeTime("%ds" % buff[i.Effect].time_left)
