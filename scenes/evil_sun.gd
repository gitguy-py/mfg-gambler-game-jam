extends Area2D

@onready var player = $"../Player"
@onready var raycast = $RayCast2D

var distance = 130
var speed = 500
var rng = RandomNumberGenerator.new()
var direction = Vector2.RIGHT


func _process(delta):
	if not $AttackDuration.is_stopped():
		raycast.target_position = to_local(player.position)
		$SunSprite2D/ArrowNode2D.look_at(player.position)
	if not $MoveDuration.is_stopped():
		global_position += direction * speed * delta


func _on_timer_timeout():
	var corner = rng.randi_range(1,4)
	if corner == 1:
		global_position = player.position + Vector2(-distance,-distance)
	if corner == 2:
		global_position = player.position + Vector2(-distance,distance)
	if corner == 3:
		global_position = player.position + Vector2(distance,distance)
	if corner == 4:
		global_position = player.position + Vector2(distance,-distance)
	$AttackDuration.start()
	$SunSprite2D/ArrowNode2D/ArrowsSprite2D.show()
	


func _on_attack_duration_timeout():
	direction = (raycast.target_position).normalized()
	$MoveDuration.start()


func _on_ending_sun():
	$Timer.start()


func _on_body_entered(body):
	body.cur_health -= 1
