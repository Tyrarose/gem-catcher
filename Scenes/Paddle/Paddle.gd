extends Area2D

const PADDLE_SPEED: float = 300.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# if Input.is_action_pressed("move_left") == true:
	# 	position.x -= PADDLE_SPEED * delta
	# elif Input.is_action_pressed("move_right") == true:
	# 	position.x += PADDLE_SPEED * delta

	var movement: float = Input.get_axis("move_left", "move_right")
	position.x += movement * PADDLE_SPEED * delta

	position.x = clampf(
		position.x,
		Game.get_vpr().position.x,
		Game.get_vpr().end.x
	)

func _on_area_entered(area: Area2D) -> void:
	print("_on_area_entered from Paddle Definition")
