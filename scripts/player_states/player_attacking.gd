class_name PlayerAttacking
extends State

@export var player: Player
@export var attack: AttackComponent
@export var reach: ReachComponent
var target: Entity
var direction: Vector2

func _ready() -> void:
	pass

func enter() -> void:
	print("entered attack state")

func update(delta: float) -> void:
	if reach.entities_in_range.is_empty():
		_on_no_reachable_enemy()
		return
	target = reach.pick_optimal()
	if entity.wants_to_attack():
		attack.try_attack(target)

func physics_update(delta: float) -> void:
	if !entity:
		return
	entity.move()
	if is_instance_valid(target):
		entity.follow_enemy(target)

func exit() -> void:
	pass

func _on_no_reachable_enemy() -> void:
	if entity.state_machine.current_state != self:
		return
	if entity.wants_to_walk():
		transitioned.emit(self, "PlayerWalking")
	elif entity.wants_to_run():
		transitioned.emit(self, "PlayerRunning")
	else:
		transitioned.emit(self, "PlayerIdle")
