extends CharacterBody2D

@onready var debug_label: Label = $DebugLabel
@onready var navigation_agent_2d: NavigationAgent2D = $NavigationAgent2D

const SPEED = 100.0


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("set_target"):
		navigation_agent_2d.target_position = get_global_mouse_position()
		
		
func _ready():
	navigation_agent_2d.velocity_computed.connect(on_velocity_computed)
	
	
func set_label():
	var s: String = 'Finished: %s\n' % navigation_agent_2d.is_navigation_finished()
	s += 'target reached? %s\n' % navigation_agent_2d.is_target_reached()
	s += 'is target reachablle? %s' % navigation_agent_2d.is_target_reachable()
	debug_label.text = s


func update_navigation():
	if navigation_agent_2d.is_navigation_finished():
		return
		
	var npp: Vector2 = navigation_agent_2d.get_next_path_position()
	rotation = global_position.direction_to(npp).angle()
	navigation_agent_2d.velocity = transform.x * SPEED
	
	
func on_velocity_computed(safe_velocity: Vector2):
	velocity = safe_velocity
	move_and_slide()
	
	
func _physics_process(delta: float) -> void:
	set_label()
	update_navigation()
