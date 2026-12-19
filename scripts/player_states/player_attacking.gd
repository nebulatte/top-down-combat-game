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
	print("in range: ", reach.entities_in_range)

func update(delta: float) -> void:
	entity.move()
	if reach.entities_in_range.is_empty():
		_on_no_reachable_enemy()
	target = reach.pick_closest()
	if entity.wants_to_attack():
		attack.deal_damage(target, attack.attack_power)

func physics_update(delta: float) -> void:
	if not entity.wants_to_attack():
		return
	direction = entity.global_position - entity.global_position
	if direction.length() > 25:
		entity.velocity = direction.normalized() * entity.SPEED * entity.RUNNING_SPEED_MULTIPLIER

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
