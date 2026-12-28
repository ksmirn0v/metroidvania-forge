class_name PlayerStateJump extends PlayerState


func enter() -> void:
	
	super.enter()
	player.animation_player.play("jump")
	player.add_debug_indicator(Color.LIME_GREEN)
	player.velocity.y = -player.jump_velocity
	
	
func exit() -> void:
	
	super.exit()
	player.add_debug_indicator(Color.YELLOW)


func handle_input(_event: InputEvent) -> PlayerState:
	
	if _event.is_action_released("jump"):
		player.velocity.y *= 0.5
		return fall
		
	return next_state


func physics_process(_delta: float) -> PlayerState:
	
	if player.is_on_floor():
		return idle
	
	if player.velocity.y >= 0:
		return fall
		
	player.velocity.x = player.direction.x * player.move_speed
		
	return next_state
