class_name PlayerHurt
extends State

@export var timer: float = 1.0
var time_left: float = timer

func _ready() -> void:
	pass # Replace with function body.

func enter() -> void:
	print("entered hurt state")
	entity.health_component.invulnerable = true

func update(delta: float) -> void:
	time_left -= delta
	if time_left <= 0:
		if entity.wants_to_idle():
			transitioned.emit(self, "PlayerIdle")
			return
		elif entity.wants_to_walk():
			transitioned.emit(self, "PlayerWalking")
			return
		elif entity.wants_to_run():
			transitioned.emit(self, "PlayerRunning")
			return

func physics_update(delta: float) -> void:
	entity.move()

func exit() -> void:
	entity.health_component.invulnerable = false
