extends AnimatedSprite2D

func _ready() -> void:
	frame_changed.connect(_on_frame_changed)
	var texture = sprite_frames.get_frame_texture(animation, 0)
	sprite_frames.set_frame(animation, 0, texture, 1)
	play("smoke_stand")

func _on_frame_changed() -> void:
	var last_frame = sprite_frames.get_frame_count(animation) - 1
	if frame == last_frame:
		_randomize_frame_zero()

func _randomize_frame_zero() -> void:
	var texture = sprite_frames.get_frame_texture(animation, 0)
	var random_duration = randf_range(8.0, 32.0)
	sprite_frames.set_frame(animation, 0, texture, random_duration)
