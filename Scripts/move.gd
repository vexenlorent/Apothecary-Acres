extends CharacterBody2D

@export var speed: float = 100.0

@onready var sprites: Array[AnimatedSprite2D] = [
	$AnimatedSprite2D,
	$AnimatedSprite2D1
]

var last_direction: String = "down"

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
