class_name Enemy
extends Entity

@onready var attack_cooldown: Timer = $AttackCooldown
var can_attack: bool = true

func _ready() -> void:
	super._ready()
	health_component.damaged.connect(_on_damaged)
	health_component.died.connect(_on_death)
	detection_component.entity_in_range.connect(_on_entity_in_range)

func move():
	move_and_slide()

func _on_damaged(source: Node, amount: float):
	print("%s received %.2f damage from %s" % [display_name, amount, source.display_name])
	state_machine.transition_to("EnemyHurt")

func _on_death(source: Node):
	print(display_name, " died from ", source.display_name)
	queue_free()

func _on_entity_in_range(enemy: Node):
	state_machine.transition_to("EnemyAttacking")

func _on_attack_cooldown_timeout():
	can_attack = true

func decide_next_state():
	if !reach_component.get_enemies():
		state_machine.transition_to("EnemyChasing")
	else:
		state_machine.transition_to("EnemyIdle")
