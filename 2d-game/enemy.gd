extends Area2D

@export var speed: float = 60.0
@export var move_distance: float = 100.0

var start_x: float
var direction: int = 1

# safely find a Sprite2D or AnimatedSprite2D child if it exists
var sprite: Node = null

func _ready() -> void:
	start_x = global_position.x
	body_entered.connect(_on_body_entered)

	# try to find a child sprite automatically
	sprite = get_node_or_null("Sprite2D")
	if sprite == null:
		sprite = get_node_or_null("AnimatedSprite2D")
	# optional: if it’s an AnimatedSprite2D, start "walk" animation
	if sprite and sprite.has_method("play"):
		sprite.play("walk")

func _process(delta: float) -> void:
	position.x += speed * direction * delta

	if position.x >= start_x + move_distance:
		position.x = start_x + move_distance
		direction = -1
	elif position.x <= start_x - move_distance:
		position.x = start_x - move_distance
		direction = 1

	# flip sprite if it exists
	if sprite and "flip_h" in sprite:
		sprite.flip_h = direction < 0

func _on_body_entered(body: Node) -> void:
	if body.has_method("die"):
		body.die()
