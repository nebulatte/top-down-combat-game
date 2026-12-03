class_name EnemyIdle
extends State

const MAX_PAUSE_TIME: float = 120.0

var move_direction: Vector2
var wander_time: float
var pause_time: float = MAX_PAUSE_TIME
var player: Player

func randomize_wander() -> void:
	move_direction = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
	wander_time = randf_range(1, 3)

func pause(delta: float) -> void:
	character.velocity = Vector2(0, 0)
	pause_time -= delta
	if pause_time <= 0:
		pause_time = MAX_PAUSE_TIME
		return

func enter() -> void:
	print("enemy entered idle state")
	character.sprite.play("idling")
	randomize_wander()
	player = get_tree().get_first_node_in_group("Player")

func update(delta: float) -> void:
	if wander_time > 0:
		wander_time -= delta
	else:
		pause(delta)
		randomize_wander()

func physics_update(delta: float) -> void:
	if character and pause_time > 0:
		character.velocity = move_direction * character.SPEED
	
	var direction = player.global_position - character.global_position
	if direction.length() < 80:
		transitioned.emit(self, "enemychasing")
