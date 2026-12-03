class_name Player
extends CharacterBody2D

@onready var state_machine: StateMachine = $StateMachine
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var health_component: HealthComponent = $HealthComponent
@onready var attack_component: AttackComponent = $AttackComponent
@onready var detection_range_component: DetectionRangeComponent = $DetectionRangeComponent

const SPEED: int = 100
const RUNNING_SPEED_MULTIPLIER: int = 2

func _ready() -> void:
	state_machine.start()
	detection_range_component.enemy_found.connect(_on_enemy_found)

func _on_enemy_found() -> void:
	state_machine.transition_to("PlayerAttacking")

func move() -> void:
	apply_movement()
	move_and_slide()
	
func apply_movement() -> void:
	sprite.speed_scale = 1
	# get_vector already handles the diagonal speed-up
	var vector: Vector2 = get_input_vector() * SPEED
	if Input.is_action_pressed("run"):
		sprite.speed_scale = 2
		vector *= RUNNING_SPEED_MULTIPLIER
	velocity = vector
	if velocity.x != 0:
		sprite.flip_h = velocity.x < 0

func wants_to_idle() -> bool:
	return not wants_to_walk() and not wants_to_run()

func wants_to_walk() -> bool:
	return is_holding_directional_keys() and not Input.is_action_pressed("run")

func wants_to_run() -> bool:
	return is_holding_directional_keys() and Input.is_action_pressed("run")

func wants_to_attack() -> bool:
	return Input.is_action_just_pressed("attack")

func is_holding_directional_keys() -> bool:
	return get_input_vector() != Vector2.ZERO

func get_input_vector() -> Vector2:
	return Input.get_vector("left", "right", "up", "down")
