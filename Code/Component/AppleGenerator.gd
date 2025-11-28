extends Node

class_name AppleGenerator
@export var AppleDict:Dictionary[Global.Apples, int]
@export var HP:HPManager
@export var Lev:Level
@export var GM:GameManager
@onready var hurt: AudioStreamPlayer = $Hurt

signal Picked(apple:Apple)
var levspeed:float = 0


var GoldenAppleCombo = 0
var AppleCombo = 0

func LevelUp():
	levspeed = clamp(Lev.level * 0.8 - (Lev.level * 0.2), 0, 50)
	print(levspeed)

func _ready() -> void:
	Lev.LevelUp.connect(LevelUp)

func RandomValue(dict:Dictionary[Global.Apples, int]) -> Apple:
	var pool:Array = []
	var tl:Array = []
	for i in dict:
		var w = dict[i]
		tl.resize(w)
		tl.fill(i)
		pool.append_array(tl)
		tl.clear()

	var random_value = pool.pick_random()
	print(random_value)
	print(random_value)
	var ret = Global.ApplesPath[random_value].instantiate()
	return ret

func Hit(apple:Apple):
	if apple.Tag == "T":
		return
	hurt.play()
	if apple.Tag == "G":
		GoldenAppleCombo = 0
	HP.Hit()

func AddLevel(apple:Apple):
	if apple.Tag == "A":
		if Global.hasGoldenAppleTrust:
			AppleCombo += 1
			Global.AppleCount += 1
			if AppleCombo >= 10:
				AppleCombo = clamp(AppleCombo-10, 0, 100000000)
				GoldenAppleCombo += 1
				Global.GoldenAppleCount += 1
				GM.ShowTrustGoldenAppleTip()
	if apple.Tag == "G":
		GoldenAppleCombo += 1
		Global.GoldenAppleCount += 1
	if apple.Tag == "T":
		HP.Hit()
		return
	if GoldenAppleCombo >= 3:
		GM.ShowDouble()
		Lev.AddLevel(apple.Points*2)
		GoldenAppleCombo = 0
	else:
		Lev.AddLevel(apple.Points)
	Picked.emit(apple)

func AppleFull() -> void:
	var insc:Apple = RandomValue(AppleDict)
	insc.position.x = randi_range(20, 1132)
	insc.LevelPlus = levspeed
	insc.Out.connect(Hit)
	insc.PickApple.connect(AddLevel)
	add_child(insc)
