extends Label

# Adjust how fast the rainbow cycles (seconds for one full color loop)
@export var rainbow_duration: float = 3.0

func _ready() -> void:
	start_label_sway()
	start_rainbow_cycle()

func start_label_sway() -> void:
	await get_tree().process_frame
	pivot_offset = size / 2.0
	rotation_degrees = -20.0
	
	var sway_tween := create_tween().set_loops()
	sway_tween.set_trans(Tween.TRANS_SINE)
	sway_tween.set_ease(Tween.EASE_IN_OUT)
	
	sway_tween.tween_property(self, "rotation_degrees", 20.0, 1.5)
	sway_tween.tween_property(self, "rotation_degrees", -20.0, 1.5)

func start_rainbow_cycle() -> void:
	var color_tween := create_tween().set_loops()
	# Linear transition keeps the color shift steady without pausing on red
	color_tween.set_trans(Tween.TRANS_LINEAR)
	color_tween.tween_method(_set_hue, 0.0, 1.0, rainbow_duration)

func _set_hue(hue: float) -> void:
	# Color.from_hsv(hue, saturation, value) -> 0.85 saturation gives bright pastel-vibrant colors
	modulate = Color.from_hsv(hue, 0.85, 1.0)
	
func _process(delta: float) -> void:
	# Set it initially after layout updates
	center_pivot.call_deferred()
	# Keep it centered if the text or size ever changes
	resized.connect(center_pivot)

func center_pivot() -> void:
	pivot_offset = size / 2.0
