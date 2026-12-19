class_name State
extends Node

signal transitioned(state: State, new_state_name: String)

var entity: Entity

func enter() -> void:
	pass # Replace with function body.

func exit() -> void:
	pass

func update(delta: float) -> void:
	pass
	
func physics_update(delta: float) -> void:
	pass
