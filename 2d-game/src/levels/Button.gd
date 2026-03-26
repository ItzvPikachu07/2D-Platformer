extends Button

# Path to the next level scene
@export var next_scene_path: String = "res://src/levels/level_2.tscn"

func _ready():
	# Make sure the button processes input even if the game is paused
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED

	# Optional: ensure parent UI doesn't block input
	if get_parent() and get_parent().is_class("Control"):
		get_parent().mouse_filter = Control.MOUSE_FILTER_IGNORE

	# Connect the pressed signal safely
	var callable = Callable(self, "_on_Button2_pressed")
	if not is_connected("pressed", callable):
		connect("pressed", callable)

func _on_Button2_pressed():
	print("BUTTON CLICKED!")  # Debug: confirms the button works

	# Load the next scene
	var next_scene = load(next_scene_path)
	if next_scene == null:
		push_error("Failed to load scene: %s" % next_scene_path)
		return

	var packed_scene = next_scene as PackedScene
	if packed_scene == null:
		push_error("Resource is not a valid scene: %s" % next_scene_path)
		return

	# **Unpause the game** so the new scene runs immediately
	get_tree().paused = false

	# Change to the new scene
	get_tree().change_scene_to_packed(packed_scene)
	print("Scene changed to:", next_scene_path)
