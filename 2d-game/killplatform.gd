extends Area2D

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS

func _physics_process(delta):
	for body in get_overlapping_bodies():
		if body.is_in_group("player"):
			get_tree().paused = false
			get_tree().reload_current_scene()
