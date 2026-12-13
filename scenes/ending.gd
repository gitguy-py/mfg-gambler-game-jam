extends Area2D

const SNAIL_ENNEMY = preload("res://scenes/snail_ennemy.tscn")


@onready var player = $"../Player"
@onready var plr_start_pos = player.global_position
var current_level = 12

var active_curses = []
var all_curses = ["You are now twice as big.",
				"Every 10 seconds, you won't be able to move for 3 seconds.",
				"You're jump power is now reduced.",
				"You can now only breath manually. A button will appear on your screen every 2 seconds, make sure to press it.",
				"You will not be able to see yourself.",
				"The creatures in this land will move faster.",
				"I blinded you. You cannot see in front of you.",
				"Every second, there is a 2.5% chance you get a surprise.",
				"I gave a heart to the sun and his mission is to eliminate you.",
				"Your jumps are now limited.",
				"Your inputs are shuffled. This is probably one of the worst curses you can get."
				]
var rng = RandomNumberGenerator.new()
var new_curse

signal restart_lvl

signal breath_start
signal no_move
signal jumpscare
signal sun
signal shuffle_inputs

func dialog(text):
	%Label.show()
	%Label.text = text

func _on_body_entered(body):
	if body.get_collision_layer() == 1:
		if current_level < 11:
			
			new_curse = all_curses[rng.randi_range(0,all_curses.size()-1)]
			
			if current_level == 0:
				#DIALOGUE STATUE
				$"../TextBox".start_dialogue(["Ah, a new visitor i see...",
											"you want to get a wish, dont you?",
											"well it wont be this easy. prove me you're a worthy soul, and i will let you get it.",
											"you will need to traverse this plain 11 times, and only then will you get whatever you want",
											"but it wont be that simple. everytime you come back here, i will give you a new curse.",
											"if you can survive that much suffering, i will remove all of it and the wish will be yours.",
											"Anyways, let the games begin. Your first curse is...",
											str(new_curse)])
			if current_level == 1:
				$"../TextBox".start_dialogue(["It seems like this didn't affect you as much as I thought.", 
											"Don't worry, it will get much worse.",
											"From now on, " + new_curse])
			if current_level == 2:
				$"../TextBox".start_dialogue(["Are you starting to feel it?",
				 "If not, you will very soon understand.",
				new_curse])
			if current_level == 3:
				$"../TextBox".start_dialogue(["All right, it seems you are tougher than I thought.",
				"But I don't think you are gonna make it to the end. I planned a lot of things for you.",
				"This one is my personnal favourite. " + new_curse])
			if current_level == 4:
				$"../TextBox".start_dialogue(["You're not thinking you are getting used to this, are you?",
				"Because if that's the case, you're wrong.",
				new_curse])
			if current_level == 5:
				$"../TextBox".start_dialogue(["You are really determined to get that wish.",
				"In my 500 years of existence, no one has ever made it to the end.",
				"It will get harder and harder as you go.",
				"This is the next curse : " + new_curse])
			if current_level == 6:
				$"../TextBox".start_dialogue(["You are halfway there. You might actually make it to the end...",
				"But I think this next curse will get you some trouble.",
				new_curse])
			if current_level == 7:
				$"../TextBox".start_dialogue(["I didn't think you would actually get that far.",
				"I have to say, you are the first human to impress me.",
				"I might actually start to believe in you, but lets not dream of inacheavable things. " + new_curse])
			if current_level == 8:
				$"../TextBox".start_dialogue(["You have acomplished what has never been acomplished. Keep going.",
				new_curse])
			if current_level == 9:
				$"../TextBox".start_dialogue(["There are only 3 curses left, human.",
				"I know you can do it. You have to.",
				new_curse])
			if current_level == 10:
				$"../TextBox".start_dialogue(["Wow, you're almost to the end.",
				"I think I believe in you now. I wonder what will you wish for.",
				new_curse])
			if current_level == 11:
				
				$"../TextBox".start_dialogue(["This is the final challenge.",
				"If you can come back here one last time, I will grant you one wish.",
				"Your final curse...",
				new_curse])
			
		else:
			$"../TextBox".start_dialogue(["Human, you...",
			"You actually did it...",
			"You were able to survive my 11 curses, all at once!",
			"I am very impressed. You did a great job.",
			"Well, there is only one thing I have to ask you now.",
			"What do you wish for?"])



func _on_text_box_dialog_finished():
	current_level += 1
	print(current_level)
			
	active_curses.append(new_curse)
	print(active_curses)
	all_curses.erase(new_curse)
	print(all_curses)
	
	
	
	if new_curse == "You are now twice as big.":
		player.scale *= 2
	if new_curse == "You're jump power is now reduced.":
		player.JUMP_VELOCITY /= 1.4
	if new_curse == "You can now only breath manually. A button will appear on your screen every 2 seconds, make sure to press it.":
		breath_start.emit()
	if new_curse == "You will not be able to see yourself.":
		player.modulate = Color(0.0, 0.0, 0.0, 0.0)
	if new_curse == "The creatures in this land will move faster.":
		Global.Snail_speed *= 3.25
	if new_curse == "I blinded you. You cannot see in front of you.":
		%BlindLayer.visible = true
	if new_curse == "Every 10 seconds, you won't be able to move for 3 seconds.":
		no_move.emit()
	if new_curse == "Every second, there is a 2.5% chance you get a surprise.":
		jumpscare.emit()
	if new_curse == "I gave a heart to the sun and his mission is to eliminate you.":
		sun.emit()
	if new_curse == "Your inputs are shuffled. This is probably one of the worst curses you can get.":
		shuffle_inputs.emit()
		
		
	player.global_position = plr_start_pos
	player.health += 2
	player.cur_health = player.health
	restart_lvl.emit()
