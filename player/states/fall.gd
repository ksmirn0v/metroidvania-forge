class_name PlayerStateFall extends PlayerState
	
	
func physics_process(_delta: float) -> PlayerState:
	
	if player.is_on_floor():
		player.add_debug_indicator(Color.RED)
		return idle
	
	player.velocity.x = player.direction.x * player.move_speed
	
	return next_state
