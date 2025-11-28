extends Apple

func _ready() -> void:
	Tag = "T"
	var FlashTime = Timer.new()
	FlashTime.wait_time = 0.4
	FlashTime.autostart = true
	add_child(FlashTime)
	FlashTime.start()
	FlashTime.timeout.connect(_on_tick)
	$AudioStreamPlayer.stream = Global.BoomSound.pick_random()

func _on_tick():
	$Flash.visible = !$Flash.visible
