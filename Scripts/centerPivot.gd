extends Label

func _process(delta: float) -> void:
	# Set it initially after layout updates
	center_pivot.call_deferred()
	# Keep it centered if the text or size ever changes
	resized.connect(center_pivot)

func center_pivot() -> void:
	pivot_offset = size / 2.0
