class_name EnemyIdle
extends State

@export var detection: DetectionComponent
@export var reach: ReachComponent
var player: Player
const MAX_PAUSE_TIME: float = 120.0
var move_direction: Vector2
var wander_time: float
var pause_time: float = MAX_PAUSE_TIME

func _ready() -> void:
	pass

func randomize_wander() -> void:
	move_direction = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
	wander_time = randf_range(1, 3)

func pause(delta: float) -> void:
	entity.velocity = Vector2(0, 0)
	pause_time -= delta
	if pause_time <= 0:
		pause_time = MAX_PAUSE_TIME
		return

func enter() -> void:
	#print("enemy entered idle state")
	entity.sprite.play("idling")
	entity.sprite.speed_scale = 1
	randomize_wander()

func update(delta: float) -> void:
	if wander_time > 0:
		wander_time -= delta
	else:
		pause(delta)
		randomize_wander()

func physics_update(delta: float) -> void:
	entity.move()
	player = reach.get_faction(Entity.Faction.PLAYER).front()
	if entity and pause_time > 0:
		entity.velocity = move_direction * entity.speed
	if not reach.get_faction(Entity.Faction.PLAYER).is_empty():
		transitioned.emit(self, "enemychasing")
		return
