class_name EnemyAttacking
extends State

@export var enemy: Enemy
@export var attack: AttackComponent
@export var reach: ReachComponent
@export var attack_cooldown: Timer
var target: Entity
var direction: Vector2

func _ready() -> void:
	pass # Replace with function body.

func calculate_distance(target: Node2D) -> float:
	return entity.global_position.distance_to(target.global_position)

func in_attacking_distance(target: Node2D) -> bool:
	return calculate_distance(target) <= 20.0

func enter() -> void:
	pass

func update(delta: float) -> void:
	pass

func physics_update(delta: float) -> void:
	entity.move()
	if reach.entities_in_range.is_empty():
		transitioned.emit(self, "EnemyIdle")
		return
	target = reach.pick_closest()
	if !target:
		return
	if in_attacking_distance(target) and entity.can_attack: # Replace with when the enemy is close enough to the player
		attack.try_attack(target)
	else:
		entity.follow_enemy(target)
