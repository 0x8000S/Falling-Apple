extends Sprite2D

class_name Level

@onready var LevelBar: Sprite2D = $Sprite2D
@onready var max_width:int = LevelBar.region_rect.size.x
@onready var LevelUP: AudioStreamPlayer = $AudioStreamPlayer
@onready var l: Label = $L
var level:int = 0

var tw:Tween = null
var drop:float = 0
signal LevelUp

func _ready() -> void:
	SilpValue(0)

func PushBar():
	AddLevel(drop)

func SilpValue(num):
	var ani:Tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_IN_OUT)
	ani.finished.connect(PushBar)
	ani.tween_property(LevelBar, "region_rect", Rect2(0, LevelBar.region_rect.position.y, num, LevelBar.region_rect.size.y), 0.6)
	await ani.finished
func AddLevel(num:float):
	var max = level * 0.05 + 50
	print(num * max_width / max)
	drop += num * max_width / max
	if tw == null or not tw.is_valid():
		_process_bar()

func _process_bar() -> void:
	if drop <= 0:
		return
	
	var traget = clamp(LevelBar.region_rect.size.x+drop, 0, max_width)
	var new = (LevelBar.region_rect.size.x + drop) - max_width
	drop = 0
	tw = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_IN_OUT)
	var end = Rect2(LevelBar.region_rect.position.x, LevelBar.region_rect.position.y, traget, LevelBar.region_rect.size.y)
	tw.tween_property(LevelBar, "region_rect", end, 0.6)
	if traget >= max_width:
		tw.finished.connect(_max_process.bind(new))
	else:
		tw.finished.connect(_process_bar)

func _max_process(over_has:float):
	LevelUP.play()
	level += 1
	l.text = "Level:%d" % level
	emit_signal("LevelUp")
	tw = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_IN_OUT)
	var ends = Rect2(0, LevelBar.region_rect.position.y, 0, LevelBar.region_rect.size.y)
	tw.tween_property(LevelBar, "region_rect", ends, 0.6)
	await tw.finished
	drop = over_has
	_process_bar()
