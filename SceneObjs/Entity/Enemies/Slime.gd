# HELP: https://docs.godotengine.org/en/4.6/tutorials/navigation/navigation_using_navigationagents.html
class_name Slime extends Enemy

static var HOP_FREQUENCY : float = 2
static var HOP_INTENSITY : float = 4


@export var charge_attack_radius: float = 2.0
@export var chargeup_time : float = 1.0

@onready var _charging_up : bool = false
@onready var _charge : float = 0
@onready var _original_slime_scale : Vector3 = scale
@onready var _time_since_last_hop : float = 0.0
@onready var _slime_growth_curve : Curve = preload("res://SceneObjs/Entity/Enemies/slime_growth_curve.tres")
@onready var _hitbox : Area3D = $Hitbox


func _ready() -> void:
	health_bar_y_pos = 1.2
	super()

func _physics_process(delta: float) -> void:
	super(delta)
	_slime_movement(delta)
	if _charging_up: _attack_animation(delta)

	

func _slime_movement(delta : float) -> void:
	# Update timers
	_time_since_last_hop += delta
	#look_at(player.global_position)
	rotation.x = 0
	rotation.z = 0
	if _health_sprite_timer > HEALTH_SHOW_TIME:
		pass
		# TODO: update health gui move to enemy class
		#health_gui_update(6, 10)
	# Do not query when the map has never synchronized and is empty.
	if _navigation_agent == null || NavigationServer3D.map_get_iteration_id(_navigation_agent.get_navigation_map()) == 0:
		return
	if _navigation_agent.is_navigation_finished():
		return
	
	var next_path_position: Vector3 = _navigation_agent.get_next_path_position()
	var new_dir: Vector3 = (global_position.direction_to(next_path_position)).normalized()
	var dist_to_target : float = global_position.distance_to(_player.global_position)
	
	var next_path_pos = _navigation_agent.get_next_path_position()
	var focus_point = Vector3(next_path_pos.x, global_position.y, next_path_pos.z)
	look_at(focus_point + Vector3(0.1, 0, 0))
	
	if _time_since_last_hop > HOP_FREQUENCY:
		# Cancel any charging if player leaves radius
		new_dir.y = 1
		apply_impulse(HOP_INTENSITY * new_dir)
		_time_since_last_hop = 0

# Nothing complicated here as the slime is just an expandig sphere
func attack(target: Node3D) -> void:
	if !_charging_up: _charging_up = true

func _attack_animation(delta : float) -> void:
	#var _dist_to_target = _current_target.global_position.distance_to(global_position)
	# This is a formula for a gaussian curve-like graph
	var factor : float = _charge / chargeup_time
	# Hitem at the peak
	if _charge <= 0.7 && _charge + delta > 0.7:
		print(_hitbox.get_overlapping_bodies())
	# Scale slime
	#scale = (1.0 + _slime_growth_curve.sample(factor)) * _original_slime_scale
	_charge += delta
	if _charge > chargeup_time:
		_charge = 0 
		_charging_up = false

func _on_body_entered(body: Node3D) -> void:
	pass
