extends Control

class_name HoneyShop
@onready var RootWindow: PanelContainer = $RootWindow
@onready var ErrorWindow: PanelContainer = $ErrorWindow
@export var GM:GameManager
@export var ShopButton:TextureButton
@onready var CountText:Label = $RootWindow/RootMargin/RootHC/TitleVC/IconVC/Count

func _ready() -> void:
	CountText.text = str(Global.HoneyCount)
	ShopButton.pressed.connect(WhenShopIconButtonPressed)

func Buy(btn: BaseCard) -> void:
	if Global.HoneyCount >= btn.Cost:
		Global.HoneyCount -= btn.Cost
		CountText.text = str(Global.HoneyCount)
		GM.GetComponent(Global.Components.CardManager).EffectAnalyzer(btn.Effect)
	else:
		RootWindow.visible = false
		ErrorWindow.visible = true


func WhenOkButtonPressed() -> void:
	ErrorWindow.visible = false
	RootWindow.visible = true


func WhenCloseButtonPressed() -> void:
	RootWindow.visible = false
	get_tree().paused = false


func WhenShopIconButtonPressed() -> void:
	CountText.text = str(Global.HoneyCount)
	RootWindow.visible = true
	get_tree().paused = true
