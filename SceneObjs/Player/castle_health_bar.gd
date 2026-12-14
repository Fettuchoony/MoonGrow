extends Control

@onready var _fill : ColorRect = $Background/Container/Fill
@onready var _fill_container : Control = $Background/Container

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_health_bar(amt : int, max : int) -> void:
	print("updated castle health bar to: " + str(amt))
