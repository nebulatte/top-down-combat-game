class_name PlayerRunning
extends State


func enter() -> void:
	print("entered run state")
	entity.sprite.play("running")

func update(delta: float) -> void:
	entity.move()

func physics_update(delta: float) -> void:
	if entity.wants_to_idle():
		transitioned.emit(self, "PlayerIdle")
		return
	if entity.wants_to_walk():
		transitioned.emit(self, "PlayerWalking")
		return
