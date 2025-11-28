extends TextureRect

class_name BuffSlot
@export var Effect:Global.Effect

func Init(ef:Global.Effect):
	Effect = ef
	$EfName.text = Global.EffectCharacterReferenceTable[ef]
	texture = load(Global.EffectIcons[ef])
func ChangeLifeTime(t:String):
	$LeftTime.text = t
