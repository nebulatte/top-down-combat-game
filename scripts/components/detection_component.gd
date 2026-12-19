class_name DetectionComponent
extends Area2D

signal entity_in_range(entity: Entity)
signal entity_out_of_range(entity: Entity)

var parent: Entity = get_parent()

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	print("ENEMY FOUND")
	print(get_parent().name, " detected ", body.name)
	if body is Entity and body != parent:
		entity_in_range.emit(body)

func _on_body_exited(body: Node2D) -> void:
	print("ENEMY LEFT")
	if body is Entity and body != parent:
		entity_out_of_range.emit(body)
