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
	return null
	
	
func physics_process(_delta: float) -> PlayerState:
	return null
