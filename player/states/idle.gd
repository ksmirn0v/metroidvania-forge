class_name PlayerStateIdle extends PlayerState


func init() -> void:
	print("init: ", name)
	pass


func enter() -> void:
	print("enter: ", name)
	pass
	
	
func exit() -> void:
	print("exit: ", name)
	pass
	
	
func handle_input(_event: InputEvent) -> PlayerState:
	return null
	
	
func process(_delta: float) -> PlayerState:
	if player.direction.x != 0:
		return run
	return next_state
	
	
func physics_process(_delta: float) -> PlayerState:
	player.velocity.x = 0.0
	
	return next_state
