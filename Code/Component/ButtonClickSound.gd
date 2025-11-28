extends Node


@onready var SoundPlayer: AudioStreamPlayer = $AudioStreamPlayer


func Play():
	SoundPlayer.play()

func _ready() -> void:
	var pa:Button = get_parent()
	pa.pressed.connect(Play)
