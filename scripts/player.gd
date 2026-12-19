class_name Player
extends Entity

@onready var dash_cooldown: Timer = $DashCooldown

const SPEED: int = 50
const RUNNING_SPEED_MULTIPLIER: int = 2
const DASH_VALUE: int = 300

var can_dash: bool = true

func _ready() -> void:
	state_machine.start()
	reach_component.enemy_found.connect(_on_enemy_found)

func wants_to_idle() -> bool:
	return not is_holding_directional_keys()

func wants_to_walk() -> bool:
	return is_holding_directional_keys() and not Input.is_action_pressed("run")

func wants_to_run() -> bool:
	return is_holding_directional_keys() and Input.is_action_pressed("run")

func wants_to_dash() -> bool:
	return is_holding_directional_keys() and Input.is_action_just_pressed("dash")

func wants_to_attack() -> bool:
	return Input.is_action_just_pressed("attack")

func is_holding_directional_keys() -> bool:
	return get_input_vector() != Vector2.ZERO

func get_input_vector() -> Vector2:
	return Input.get_vector("left", "right", "up", "down")

func move() -> void:
	apply_movement()
	move_and_slide()
	
func apply_movement() -> void:
	sprite.speed_scale = 1
	# get_vector already handles the diagonal speed-up
	var vector: Vector2 = get_input_vector() * SPEED
	if wants_to_run():
		sprite.speed_scale = 2
		vector *= RUNNING_SPEED_MULTIPLIER
	velocity = vector
	if wants_to_dash() and can_dash:
		dash(vector)
	if velocity.x != 0:
		sprite.flip_h = velocity.x < 0

func dash(vector: Vector2) -> void:
	velocity = vector * DASH_VALUE
	can_dash = false
	dash_cooldown.start()

func _on_dash_cooldown_timeout() -> void:
	can_dash = true
	#print("DASH IS READY!")

func _on_enemy_found() -> void:
	state_machine.transition_to("PlayerAttacking")
