class_name EnemyChasing
extends State

var player: Player
var direction: Vector2

func enter() -> void:
	#print("chasing the player")
	entity.sprite.speed_scale = 2
	player = get_tree().get_first_node_in_group("Player")

func update(delta: float) -> void:
	entity.move()

func physics_update(delta: float) -> void:
	direction = player.global_position - entity.global_position
	if direction.length() > 25:
		entity.velocity = direction.normalized() * entity.SPEED * entity.RUNNING_SPEED_MULTIPLIER
	else:
		entity.velocity = Vector2()
	
	if direction.length() > 100:
		transitioned.emit(self, "enemyidle")
