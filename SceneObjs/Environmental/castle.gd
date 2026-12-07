class_name Castle extends Node3D

@onready var _max_hp : int = 100
@onready var _hp : int = 100
#@onready var _castle_hp_bar : Control = 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func change_health(dmg : int):
	# Update value
	if _hp - dmg > _max_hp:
		_hp = _max_hp
	if _hp - dmg <= 0.0:
		_hp = 0
		_trigger_castle_death()
	# Update UI
	

func _trigger_castle_death() -> void:
	print("DEAD")

func activate() -> void:
	pass
