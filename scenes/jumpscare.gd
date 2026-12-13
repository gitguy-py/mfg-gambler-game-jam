extends Control

var rng = RandomNumberGenerator.new()

func _on_timer_timeout():
	var activate = rng.randi_range(1,35)
	if activate == 1:
		$CanvasLayer.show()
		$CanvasLayer/VideoStreamPlayer.play()
	pass # Replace with function body.


func _on_video_stream_player_finished():
	$CanvasLayer.hide()


func _on_ending_jumpscare():
	$Timer.start()
