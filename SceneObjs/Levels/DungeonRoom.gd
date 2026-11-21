class_name DungeonRoom extends Node

var _entrance : DungeonRoom

var _exits : Array[DungeonRoom]

@export var _possible_exit_pos : Array[Node3D]

## Set entrance
func _init(entrance : DungeonRoom) -> void:
	_entrance = entrance

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# A portal is any entrance/exit
func get_portals() -> Array[DungeonRoom]:
	return _exits

func get_entrance() -> DungeonRoom:
	return _entrance

func generate_exits() -> void:
	for exit_pos in _possible_exit_pos:
		generate_exits()
	pass
