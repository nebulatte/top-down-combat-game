class_name PlayerIdle
extends State


func Enter() -> void:
	print("entered idle state")
	character.sprite.play("idling")

func update(delta: float) -> void:
	pass

func physics_update(delta: float) -> void:
	if character.wants_to_walk():
		transitioned.emit(self, "playerwalking")
		return
	
	if character.wants_to_run():
		transitioned.emit(self, "playerrunning")
		return
