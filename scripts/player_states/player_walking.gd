class_name PlayerWalking
extends State


func enter() -> void:
	print("entered walk state")
	character.sprite.play("walking")

func update(delta: float) -> void:
	pass

func physics_update(delta: float) -> void:
	if character.wants_to_idle():
		transitioned.emit(self, "playeridle")
		return
	if character.wants_to_run():
		transitioned.emit(self, "playerrunning")
		return
