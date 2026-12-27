class_name Player extends CharacterBody2D


#region /// state machine variables
var states: Array[PlayerState]
var current_state: PlayerState:
	get: return states.front()
var previous_state: PlayerState:
	get: return states[1]
#endregion

#region /// standard variables
var direction: Vector2 = Vector2.ZERO
var gravity: float = 980.0
#endregion


func _ready() -> void:
	initialize_states()


func _unhandled_input(event: InputEvent) -> void:
	
	change_state(current_state.handle_input(event))


func _process(_delta: float) -> void:
	update_direction()
	change_state(current_state.process(_delta))


func _physics_process(_delta: float) -> void:
	
	velocity.x = 0
	if Input.is_action_pressed("left"):
		velocity.x = -100
	elif Input.is_action_pressed("right"):
		velocity.x = 100
	velocity.y += gravity * _delta
	move_and_slide()
	
	change_state(current_state.physics_process(_delta))
	
	
func initialize_states() -> void:
	
	states = []
	
	# gather all the states
	for state in $States.get_children():
		if state is PlayerState:
			states.append(state)
			state.player = self
	if states.size() == 0:
		return
			
	# initialize all states
	for state in states:
		state.init()
		
	# set our first state
	change_state(current_state)
	current_state.enter()
	
	
func change_state(new_state: PlayerState) -> void:
	
	if new_state == null:
		return
	
	if new_state == current_state:
		return
	
	if current_state:
		current_state.exit()
	states.push_front(new_state)
	current_state.enter()
	states.resize(3)
	
	
func update_direction() -> void:
	
	direction = Input.get_vector("left", "right", "up", "down")
