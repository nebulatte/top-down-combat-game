class_name PlayerWalking
extends State


func enter() -> void:
	print("entered walk state")
	entity.sprite.play("walking")

func update(delta: float) -> void:
	pass

func physics_update(delta: float) -> void:
	entity.move()
	if entity.wants_to_idle():
		transitioned.emit(self, "PlayerIdle")
		return
	if entity.wants_to_run():
		transitioned.emit(self, "PlayerRunning")
		return
