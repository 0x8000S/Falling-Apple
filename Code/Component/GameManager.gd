extends Node

class_name GameManager
@onready var double: Label = $Double
@onready var double_sound: AudioStreamPlayer = $DoubleSound
@export var AG:AppleGenerator
@export var p:Player
@export var HPM: HPManager
@onready var CardManagerComponent: CardManager = $CardManager
@onready var MessageManagerComponent: MessageManager = $MessageManager

func _ready() -> void:
	HPM.Zero.connect(ShowDieScreen)

func GetComponent(c:Global.Components):
	match c:
		Global.Components.HPManager:
			return HPM
		Global.Components.CardManager:
			return CardManagerComponent
		Global.Components.BuffManager:
			return $BuffManarger

func ShowDieScreen():
	get_tree().paused = true
	$DieScreen.Show()
	Global.Rest()

func ShowDouble():
	var ani:Tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	double.scale = Vector2(0,0)
	double.visible = true
	double_sound.play()
	await ani.tween_property(double, "scale", Vector2(1,1), 0.6).finished
	await get_tree().create_timer(0.2).timeout
	ani = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	await ani.tween_property(double, "scale", Vector2(0,0), 0.4).finished
	double.visible = false
	
func CreateMessageBox(Title:String, Context:String):
	MessageManagerComponent.AddMessageBox(Title, Context)
func _on_level_level_up() -> void:
	get_tree().paused = true
	for i in range(3):
		CardManagerComponent.Add()

func ShowTrustGoldenAppleTip():
	MessageManagerComponent.AddMessageBox("兑换成功!", "你的十颗苹果一兑换为一颗金苹果——金苹果信托")
