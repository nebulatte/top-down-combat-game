class_name HealthComponent
extends Node

signal health_changed(current_health: float, max_health: float)
signal damaged(source: Node, amount: float)
signal healed(amount: float)
signal died(source: Node)

var max_health: float = 1000.0
var current_health: float = max_health
var invulnerable: bool = false

func _ready() -> void:
	health_changed.emit(current_health, max_health)

func take_damage(source: Node, amount: float) -> void:
	if current_health <= 0 or invulnerable:
		return
	current_health = max(current_health - amount, 0)
	health_changed.emit(current_health, max_health)
	damaged.emit(source, amount)
	if current_health <= 0:
		died.emit(source)

func restore_health(amount: float) -> void:
	if current_health == max_health:
		return
	current_health = min(current_health + amount, max_health)
	healed.emit(amount)
	health_changed.emit(current_health, max_health)
