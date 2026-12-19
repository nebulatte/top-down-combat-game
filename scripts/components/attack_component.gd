class_name AttackComponent
extends Node

signal dealt_damage(amount: float)

@export var attack_power: float = 1000
@export var parent: Entity
@onready var reach_component: ReachComponent = $"../ReachComponent"


func _ready() -> void:
	pass # Replace with function body.

func deal_damage(target: Entity, amount: float) -> void:
	var health = target.get_node_or_null("HealthComponent")
	if !health:
		return
	health.take_damage(parent, amount)
	dealt_damage.emit(amount)
	print("DEALT ", attack_power, " DAMAGE")
