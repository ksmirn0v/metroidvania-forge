class_name PlayerStateJump extends PlayerState


func enter() -> void:
	
	super.enter()
	player.animation_player.play("jump")
	player.animation_player.pause()
	player.add_debug_indicator(Color.LIME_GREEN)
	player.velocity.y = -player.jump_velocity
	
	if player.previous_state == fall and not Input.is_action_just_pressed("jump"):
		await get_tree().physics_frame
		player.velocity.y *= 0.5
		player.change_state(fall)
	
	
func exit() -> void:
	
	super.exit()
	player.add_debug_indicator(Color.YELLOW)


func handle_input(_event: InputEvent) -> PlayerState:
	
	if _event.is_action_released("jump"):
		player.velocity.y *= 0.5
		return fall
		
	return next_state


func process(_delta: float) -> PlayerState:
	
	set_jump_frame()
	
	return next_state


func physics_process(_delta: float) -> PlayerState:
	
	if player.is_on_floor():
		return idle
	
	if player.velocity.y >= 0:
		return fall
		
	player.velocity.x = player.direction.x * player.move_speed
		
	return next_state
	
	
func set_jump_frame() -> void:
	
	var frame: float = remap(
		player.velocity.y,
		-player.jump_velocity,
		0.0,
		0.0,
		0.5
	)
	player.animation_player.seek(frame)
	
