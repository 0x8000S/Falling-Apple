extends Node2D


func _on_button_pressed() -> void:
	$HPManager.AddHP()
	


func _on_button_2_pressed() -> void:
	$HPManager.HP = int($LineEdit.text)
	$HPManager.Sync()


func _on_button_3_pressed() -> void:
	$HPManager.Hit()


func _on_button_4_pressed() -> void:
	$Bar.AddLevel(10)


func _on_button_5_pressed() -> void:
	$MessageManager.AddMessageBox("Title", "This is a test message.")
