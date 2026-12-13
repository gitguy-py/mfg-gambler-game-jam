extends Control


func _ready():
	$CanvasLayer.hide()


func _on_ending_breath_start():
	$BreathCD.start()

#show button, go to random pos
func _on_breath_cd_timeout():
	$CanvasLayer/BreathButton.position.x = RandomNumberGenerator.new().randf_range(0,get_viewport().get_visible_rect().size[0]) - 150
	$CanvasLayer/BreathButton.position.y = RandomNumberGenerator.new().randf_range(0,get_viewport().get_visible_rect().size[1]) - 150
	$CanvasLayer.show()
	$BreathDeadZone.start()

#breath successful
func _on_breath_button_pressed():
	$BreathCD.start()
	$BreathDeadZone.stop()
	$CanvasLayer.hide()
	print('pressed')

#breath fail
func _on_breath_dead_zone_timeout():
	$"../Ending".restart_lvl.emit()
