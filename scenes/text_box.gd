extends Control

var dialogue_lines = []
var cur_line_index = 0
var dialogue_active = false

signal dialog_finished

func _ready():
	%Label.visible = false
	
func start_dialogue(lines):
	get_tree().paused = true
	dialogue_lines = lines
	cur_line_index = 0
	dialogue_active = true
	%Label.visible = true
	%Label.text = dialogue_lines[cur_line_index]

func _input(event):
	if not dialogue_active:
		return
	if event.is_action_pressed("next_dialog"):
		advance_dialog()
		
func advance_dialog():
	if cur_line_index < dialogue_lines.size() -1:
		cur_line_index += 1
		%Label.text = dialogue_lines[cur_line_index]
	else:
		get_tree().paused = false
		dialogue_active = false
		%Label.visible = false
		dialog_finished.emit()
		
