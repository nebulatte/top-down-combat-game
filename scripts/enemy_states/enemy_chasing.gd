class_name EnemyChasing
extends State

var player: Player
var direction: Vector2

func enter() -> void:
	print("chasing the player")
	player = get_tree().get_first_node_in_group("Player")

func update(delta: float) -> void:
	pass

func physics_update(delta: float) -> void:
	direction = player.global_position - character.global_position
	if direction.length() > 25:
		character.velocity = direction.normalized() * character.SPEED * character.RUNNING_SPEED_MULTIPLIER
	else:
		character.velocity = Vector2()
	
	if direction.length() > 100:
		transitioned.emit(self, "enemyidle")
