class_name PlayerAttacking
extends State

var enemy: CharacterBody2D

func _ready() -> void:
	pass # Replace with function body.

func enter() -> void:
	print("entered attacking state")

func update(delta: float) -> void:
	pass

func physics_update(delta: float) -> void:
	if character.wants_to_attack:
		pass

func exit() -> void:
	if character.wants_to_idle():
		transitioned.emit(self, "PlayerIdle")
	elif character.wants_to_walk():
		transitioned.emit(self, "PlayerWalking")
	elif character.wants_to_run():
		transitioned.emit(self, "PlayerRunning")
