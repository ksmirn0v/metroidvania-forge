class_name Player extends CharacterBody2D


const DEBUG_JUMP_INDICATOR = preload("uid://cagsp35axl5wh")

#region /// on ready variables
@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_stand: CollisionShape2D = $CollisionStand
@onready var collision_crouch: CollisionShape2D = $CollisionCrouch
@onready var one_way_platform_shapecast: ShapeCast2D = $OneWayPlatformShapecast
@onready var animation_player: AnimationPlayer = $AnimationPlayer
#endregion


#region /// export variables
@export var move_speed: float = 150.0
@export var jump_velocity: float = 450.0
@export var coyote_time: float = 0.125
@export var jump_buffer_time: float = 0.2
@export var deceleration_rate: float = 10.0
@export var max_fall_velocity: float = 600.0
@export var debug_indicator_active: bool = false
#endregion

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
var gravity_multiplier: float = 1.0
#endregion


func _ready() -> void:
	
	if get_tree().get_first_node_in_group("Player") != self:
		self.queue_free()
	initialize_states()
	self.call_deferred("reparent", get_tree().root)


func _unhandled_input(event: InputEvent) -> void:
	
	change_state(current_state.handle_input(event))


func _process(_delta: float) -> void:
	
	update_direction()
	change_state(current_state.process(_delta))


func _physics_process(_delta: float) -> void:
	
	velocity.y += gravity * _delta * gravity_multiplier
	velocity.y = clampf(velocity.y, -1000.0, max_fall_velocity)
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
	$Label.text = current_state.name
	
	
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
	$Label.text = current_state.name
	
	
func update_direction() -> void:
	
	var prev_direction: Vector2 = direction
	
	var x_axis = Input.get_axis("left", "right")
	var y_axis = Input.get_axis("up", "down")
	direction = Vector2(x_axis, y_axis)
	
	if prev_direction.x != direction.x:
		if direction.x < 0:
			sprite.flip_h = true
		elif direction.x > 0:
			sprite.flip_h = false
	
	
func add_debug_indicator(color: Color = Color.RED) -> void:
	
	if debug_indicator_active:
		var debug_indicator: Node2D = DEBUG_JUMP_INDICATOR.instantiate()
		get_tree().root.add_child(debug_indicator)
		debug_indicator.global_position = global_position
		debug_indicator.modulate = color
		await get_tree().create_timer(3.0).timeout
		debug_indicator.queue_free()
