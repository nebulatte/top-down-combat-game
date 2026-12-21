class_name DetectionComponent
extends Area2D

signal entity_in_range(entity: Entity)
signal entity_out_of_range(entity: Entity)

@onready var parent: Entity = get_parent()

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func not_self_or_ally(body: Entity) -> bool:
	return body != parent and body.faction != parent.faction

func _on_body_entered(body: Node2D) -> void:
	if body is not Entity:
		return
	if parent is Player:
		print("ENEMY FOUND")
		print(get_parent().name, " detected ", body.name)
	if not_self_or_ally(body):
		entity_in_range.emit(body)

func _on_body_exited(body: Node2D) -> void:
	if body is not Entity:
		return
	if parent is Player:
		print("ENEMY LEFT")
	if not_self_or_ally(body):
		entity_out_of_range.emit(body)
