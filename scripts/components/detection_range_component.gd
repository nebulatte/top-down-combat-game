class_name DetectionRangeComponent
extends Area2D

signal enemy_found(direction: Vector2)

func _ready() -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	var health = body.get_node_or_null("HealthComponent")
	if health:
		var distance = get_parent().global_position - body.global_position
		enemy_found.emit(distance)
