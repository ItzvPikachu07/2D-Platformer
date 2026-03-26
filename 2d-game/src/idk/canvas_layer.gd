extends CanvasLayer

@onready var button = $Button

func _ready():
	visible = false
	
	# 🔥 THIS FIXES YOUR PROBLEM
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	button.pressed.connect(_on_replay_pressed)

func show_win():
	visible = true
	get_tree().paused = true

func _on_replay_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()
