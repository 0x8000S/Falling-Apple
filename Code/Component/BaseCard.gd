extends Button

class_name BaseCard
signal Click(btn:BaseCard)
@export var Cost:int
@onready var icons: TextureRect = $Icon
@onready var title: Label = $Title
@onready var context: Label = $Context
@export var State: Global.CardState
@export var ShopNode: HoneyShop
@export var Effect:Global.Effect

func _ready() -> void:
	if State != Global.CardState.GenerateCards:
		$Cost.text = "花费" + str(Cost) + "蜂蜜"
		Click.connect(ShopNode.Buy)


func _on_pressed() -> void:
	Global.UseCard += 1
	Click.emit(self)
