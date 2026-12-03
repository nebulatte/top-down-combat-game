class_name AttackComponent
extends Node

signal dealt_damage(amount: float)

@export var attack: float = 100


func _ready() -> void:
	pass # Replace with function body.

func deal_damage(target: CharacterBody2D, amount: float) -> void:
	var health = target.get_node_or_null("HealthComponent")
	if !health:
		return
	health.take_damage(amount)
	dealt_damage.emit(amount)
