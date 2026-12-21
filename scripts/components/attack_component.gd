class_name AttackComponent
extends Node

signal dealt_damage(amount: float)

@export var attack_power: float = 100
@export var parent: Entity
@export var attack_range: float = 50.0
@onready var cooldown: Timer = $AttackCooldown
var _ready_to_attack: bool = true


func _ready() -> void:
	cooldown.timeout.connect(_on_cooldown_timeout)

func deal_damage(target: Entity, amount: float) -> void:
	var health = target.get_node_or_null("HealthComponent")
	if !health:
		return
	health.take_damage(parent, amount)
	dealt_damage.emit(amount)

func try_attack(target: Entity) -> bool:
	if _ready_to_attack == false or target == null:
		return false
	if get_parent().global_position.distance_to(target.global_position) > attack_range:
		return false
	deal_damage(target, attack_power)
	_ready_to_attack = false
	cooldown.start()
	return true

func _on_cooldown_timeout():
	_ready_to_attack = true
