class_name EnemyChasing
extends State

@export var reach: ReachComponent
var direction: Vector2

func enter() -> void:
	#print("chasing the player")
	entity.sprite.speed_scale = 2

func update(delta: float) -> void:
	pass

func physics_update(delta: float) -> void:
	entity.move()
	var player = reach.get_faction(Entity.Faction.PLAYER).get(0)
	if !player:
		entity.velocity = Vector2()
		transitioned.emit(self, "EnemyIdle")
		return
	entity.follow_enemy(player)
	if entity.global_position.distance_to(player.global_position) <= entity.attack_component.attack_range:
		transitioned.emit(self, "EnemyAttacking")
