extends Area2D

var is_dead = false


func _process(delta):
	if scale.x == -1:
		position.x += Global.Snail_speed * delta
	else:
		position.x -= Global.Snail_speed * delta


func _on_hit_area_body_entered(body):
	if body.get_collision_layer() == 1:
		if $NoStomp.is_stopped():
			is_dead = true
			print("stomp")
			body.velocity.y = body.JUMP_VELOCITY / 2.5
			queue_free()


func _on_body_entered(body):

	if body.name == "terrain":
		if scale.x > 0:
			scale.x = -1
			return
		if scale.x < 0:
			scale.x = 1
			return
		print(scale)
	if body.name == "Player":
		if not is_dead:
			$NoStomp.start()
			var knockback_direction = (body.global_position - global_position).normalized()
			body.apply_knockback(knockback_direction,300,0.1)
			body.cur_health -= 1
			print("damage")
			
	
	
