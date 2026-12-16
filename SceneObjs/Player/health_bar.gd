extends ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_shader_parameter("scale", size)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
