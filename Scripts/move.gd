extends CharacterBody2D

@export var speed: float = 50.0

@onready var sprites: Array[AnimatedSprite2D] = [
	$AnimatedSprite2D,
	$AnimatedSprite2D1,
	$AnimatedSprite2D2,
	$AnimatedSprite2D3,
	$AnimatedSprite2D4
]

var last_direction: String = "down"

func _process(delta: float) -> void:
	if VariableTable.game_data["time"] == 120:
		player_die()

func player_die():
	VariableTable.game_data["coins"] -= 100
	reset("120death")

func reset(a):
	if a == "120death":
		VariableTable.game_data["energy"] -= 50
		position = Vector2(586, 117)
	if a == "killed":
		position = Vector2(586, 117)

func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	velocity = direction * speed
	move_and_slide()
	
	update_animation(direction)

func update_animation(direction: Vector2) -> void:
	if direction == Vector2.ZERO:
		for sprite in sprites:
			sprite.stop()
			sprite.flip_h = false
			sprite.animation = "walk_down"
			sprite.frame = 0
		return

	var anim_name: String
	var should_flip: bool = false

	if abs(direction.x) >= abs(direction.y):
		if direction.x > 0:
			last_direction = "right"
		else:
			last_direction = "left"
			should_flip = true
		anim_name = "walk_right"
	else:
		last_direction = "down" if direction.y > 0 else "up"
		anim_name = "walk_" + last_direction

	for sprite in sprites:
		sprite.flip_h = should_flip
		sprite.play(anim_name)
