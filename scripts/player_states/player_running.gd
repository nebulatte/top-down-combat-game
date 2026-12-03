class_name PlayerRunning
extends State


func enter() -> void:
	print("entered run state")
	character.sprite.play("running")

func update(delta: float) -> void:
	pass

func physics_update(delta: float) -> void:
	if character.wants_to_idle():
		transitioned.emit(self, "playeridle")
		return
	
	if character.wants_to_walk():
		transitioned.emit(self, "playerwalking")
		return
