extends Node

@onready var start : DungeonRoom

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start.generate_exits()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
