extends Panel

class_name MessageBox

@onready var bodyL: Label = $Body
@onready var titleL: Label = $Title
signal TimeOut(mb:MessageBox)
var WaitTime:float = 0.0
func Init(title:String, Context:String):
	titleL.text = title
	bodyL.text = Context
	$Timer.start()

func StopTimer():
	$Timer.stop()
	WaitTime = $Timer.wait_time

func ContinueTimer():
	$Timer.start()

func _on_timer_timeout() -> void:
	TimeOut.emit(self)
