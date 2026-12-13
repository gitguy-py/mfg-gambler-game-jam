extends Node2D


const SNAIL_ENNEMY = preload("res://scenes/snail_ennemy.tscn")

@onready var player = $Player
@onready var plr_start_pos = player.global_position

func _ready():
	for snail_spawner in $ennemies.get_children():
		var snail = SNAIL_ENNEMY.instantiate()
		$ennemies.add_child(snail)
		snail.position = snail_spawner.position
		snail.scale = snail_spawner.scale
		

func _on_ending_restart_lvl():
	for snail_spawner in $ennemies.get_children():
		if snail_spawner is Area2D:
			snail_spawner.queue_free()
		else:
			var snail = SNAIL_ENNEMY.instantiate()
			$ennemies.call_deferred("add_child",snail)
			snail.position = snail_spawner.position
			snail.scale = snail_spawner.scale
	player.global_position = plr_start_pos
	player.cur_health = player.health
	player.limited_jumps = 20
	


	


func _on_ending_no_move():
	$MoveCD.start()


func _on_move_cd_timeout():
	player.process_mode = Node.PROCESS_MODE_DISABLED
	$NoMoveTime.start()


func _on_no_move_time_timeout():
	player.process_mode = Node.PROCESS_MODE_INHERIT
	$MoveCD.start()


func _on_void_area_body_entered(body):
	$Ending.restart_lvl.emit()
