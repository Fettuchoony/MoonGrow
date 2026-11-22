class_name HealthBar extends Node3D

# Space between the health and the background (percent of full size)
@onready var _border_thickness : float = 0.95
@onready var _bar : MeshInstance3D = MeshInstance3D.new()
# I moved this to its own prefab to avoid weird resource sharing between bars
@onready var _hp : MeshInstance3D = preload("res://SceneObjs/Entity/HealthBarScene.tscn").instantiate()
@onready var _max_hp : int = 1
@onready var _width : float = 4.0

var _enemy

func _init(max_hp : int = 1) -> void:
	_max_hp = max_hp
	if _max_hp <= 0:
		printerr("HealthBar: Enemy spawned without max_hp set or it is <= 0.0")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_enemy = get_parent()
	add_child(_bar)
	add_child(_hp)
	if !is_instance_valid(_enemy):
		printerr("HealthBar: Health Bar spawned without proper enemy parent")
	_bar.mesh = load("res://SceneObjs/UI/HPBarBackground.tres")
	_bar.mesh.size.x = _width
	_hp.mesh.size = _border_thickness * _bar.mesh.size
	_hp.mesh.center_offset.z = 0.02


func update_health_bar(curr: int):
	var percent_full : float = float(_enemy.health) / float(_enemy.max_health)
	var x_pos = (_bar.mesh.size.x)/2.0 * (percent_full - 1.0)
	var x_scale = percent_full * _width
	var y_scale = _bar.mesh.size.y
	_hp.mesh.size = _border_thickness * Vector2(x_scale, y_scale)
	_hp.mesh.center_offset.x = x_pos
	
