extends Panel


func Show():
	visible = true
	$Score.text = "分数: " + str(Global.AppleCount + Global.GoldenAppleCount * 2 + Global.UseCard * 8 )



func _on_rest_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()




func _on_quit_pressed() -> void:
	get_tree().quit()
