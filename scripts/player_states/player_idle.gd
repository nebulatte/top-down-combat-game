class_name PlayerIdle
extends State


func enter() -> void:
	print("entered idle state")
	entity.sprite.play("idling")

func update(delta: float) -> void:
	entity.move()

func physics_update(delta: float) -> void:
	if entity.wants_to_walk():
		transitioned.emit(self, "PlayerWalking")
		return
	if entity.wants_to_run():
		transitioned.emit(self, "PlayerRunning")
		return
