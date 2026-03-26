extends Area2D

func _physics_process(delta):
	for body in get_overlapping_bodies():
		if body.is_in_group("player"):
			var win_ui = get_tree().get_first_node_in_group("win_ui")
			if win_ui:
				win_ui.show_win()
