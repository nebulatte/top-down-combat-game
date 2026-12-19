class_name HealthComponent
extends Node

signal health_changed(current_health: float, max_health: float)
signal damaged(amount: float)
signal died(source: Node)

var max_health: float = 1000.0
var current_health: float = max_health

func _ready() -> void:
	pass # Replace with function body.

func take_damage(source: Node, amount: float) -> void:
	if current_health <= 0:
		return
	current_health = max(current_health - amount, 0)
	health_changed.emit(current_health, max_health)
	damaged.emit(amount)
	if current_health <= 0:
		
		died.emit(source)

func restore_health(amount: float) -> void:
	if current_health == max_health:
		return
	current_health = min(current_health + amount, max_health)
	health_changed.emit(amount)
