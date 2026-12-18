extends CharacterBody2D

enum State { IDLE, MOVE, SMOKE }

@export var speed: float = 50.0
@export var min_move_time: float = 1.0
@export var max_move_time: float = 3.0
@export var min_idle_time: float = 0.5
@export var max_idle_time: float = 2.0
@export_range(0.0, 1.0) var smoke_chance: float = 0.2
@export var min_smoke_loops: int = 3
@export var max_smoke_loops: int = 6

@onready var sprites: Array[AnimatedSprite2D] = [
	$AnimatedSprite2D
]

var last_direction: String = "down"
var move_direction: Vector2 = Vector2.ZERO
var state_timer: float = 0.0
var current_state: State = State.IDLE
var smoke_loops_remaining: int = 0

func _ready() -> void:
	sprites[0].animation_looped.connect(_on_smoke_cycle_done)
	sprites[0].animation_finished.connect(_on_smoke_cycle_done)
	_pick_next_state()

func _physics_process(delta: float) -> void:
	if current_state != State.SMOKE:
		state_timer -= delta
		if state_timer <= 0.0:
			_pick_next_state()

	velocity = move_direction * speed
	move_and_slide()

	if current_state == State.MOVE and get_slide_collision_count() > 0:
		_pick_next_state()

	if current_state != State.SMOKE:
		update_animation(move_direction)

func _pick_next_state() -> void:
	if current_state == State.MOVE:
		if randf() < smoke_chance:
			_start_smoke()
		else:
			current_state = State.IDLE
			move_direction = Vector2.ZERO
			state_timer = randf_range(min_idle_time, max_idle_time)
	else:
		current_state = State.MOVE
		move_direction = Vector2.from_angle(randf() * TAU)
		state_timer = randf_range(min_move_time, max_move_time)

func _start_smoke() -> void:
	current_state = State.SMOKE
	move_direction = Vector2.ZERO
	smoke_loops_remaining = randi_range(min_smoke_loops, max_smoke_loops)

	for sprite in sprites:
		sprite.flip_h = false
		sprite.frame = 0
		sprite.play("smoke_stand")

func _on_smoke_cycle_done() -> void:
	if current_state != State.SMOKE:
		return

	smoke_loops_remaining -= 1
	if smoke_loops_remaining <= 0:
		_pick_next_state()
	elif not sprites[0].sprite_frames.get_animation_loop("smoke_stand"):
		for sprite in sprites:
			sprite.frame = 0
			sprite.play("smoke_stand")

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
