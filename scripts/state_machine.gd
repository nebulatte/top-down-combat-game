class_name StateMachine
extends Node

@export var initial_state: State
@onready var entity: Entity = owner

var states: Dictionary = {}
var current_state: State

func _ready() -> void:
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.entity = entity
			child.transitioned.connect(_on_state_transition)
	
func start() -> void:
	if initial_state:
		current_state = initial_state
		current_state.enter()

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)

func _on_state_transition(state: State, new_state_name: String):
	if state != current_state:
		return
	transition_to(new_state_name)
	
func transition_to(new_state_name: String):
	var new_state = states.get(new_state_name.to_lower())
	if !new_state:
		print("No such state exists: " + new_state_name)
		return
	print(entity.name, ": ", current_state.name, " -> ", new_state.name)
	current_state.exit()
	current_state = new_state
	current_state.enter()
