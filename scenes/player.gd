extends CharacterBody2D

var right_input = "move_right"
var left_input = "move_left"
var jump_input = "move_up"

var limited_jumps = 25
var health = 3
var cur_health = health
const MAX_SPEED = 110.0
const acceleration = 8
const friction = 10
var JUMP_VELOCITY = -270.0
var knockback = Vector2.ZERO
var knockback_timer: float = 0.0

var all_inputs = ["q","e","r","t","y","u","i","o","p","s","f","g","h","j","k","l",";","m","n","b","v","c","x","z"]
var rng = RandomNumberGenerator.new()
var Rand_left = all_inputs[rng.randi_range(0,all_inputs.size()-1)]
var Rand_right = all_inputs[rng.randi_range(0,all_inputs.size()-1)]
var Rand_jump = all_inputs[rng.randi_range(0,all_inputs.size()-1)]

func _ready():
	if Rand_jump == Rand_left or Rand_jump ==  Rand_right:
		Rand_jump = all_inputs[rng.randi_range(0,all_inputs.size()-1)]
	if Rand_left == Rand_jump or Rand_left ==  Rand_right:
		Rand_left = all_inputs[rng.randi_range(0,all_inputs.size()-1)]
	if Rand_right == Rand_left or Rand_right ==  Rand_jump:
		Rand_right = all_inputs[rng.randi_range(0,all_inputs.size()-1)]
func _physics_process(delta):
	$CanvasLayer/HealthLabel.text = "Lives: " + str(cur_health)
	if cur_health == 0:
		$"../Ending".restart_lvl.emit()
	if knockback_timer > 0.0:
		velocity = knockback
		knockback_timer -= delta
		if knockback_timer <= 0:
			knockback = Vector2.ZERO
		# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed(jump_input) and is_on_floor():
		if "Your jumps are now limited." in $"../Ending".active_curses:
			$CanvasLayer/JumpsLabel.show()
			if limited_jumps > 0:
				velocity.y = JUMP_VELOCITY
			limited_jumps -= 1
			$CanvasLayer/JumpsLabel.text = "Jumps left: " + str(limited_jumps)
		else:
			velocity.y = JUMP_VELOCITY
	
	if Input.is_action_just_pressed(right_input):
		$PlayerSprite.scale.x = 1
		$AnimationPlayer.play("Move")
	if Input.is_action_just_pressed(left_input):
		$AnimationPlayer.play("Move")
		$PlayerSprite.scale.x = -1
	if Input.is_action_just_released(left_input) or Input.is_action_just_released(right_input):
		$AnimationPlayer.stop()
		$AnimationPlayer.play("RESET")
	var x_input: float = Input.get_action_strength(right_input) - Input.get_action_strength(left_input)
	var velocity_weight: float = delta * (acceleration if x_input else friction)
	velocity.x = lerp(velocity.x, x_input * MAX_SPEED, velocity_weight)
	move_and_slide()
	
	
	
func apply_knockback(direction: Vector2, force: float, knockback_duration: float):
	knockback = direction * force
	knockback_timer = knockback_duration


func _on_ending_shuffle_inputs():
	right_input = Rand_right
	left_input = Rand_left
	jump_input = Rand_jump
	$CanvasLayer/InputsLabel.show()
	$CanvasLayer/InputsLabel.text = "Left: " + left_input + "\nRight: " + right_input + "\nJump: " + jump_input
