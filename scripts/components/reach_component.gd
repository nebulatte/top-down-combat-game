class_name ReachComponent
extends Node

signal enemy_found

@export var detection_component: DetectionComponent

var entities_in_range: Array[Entity]

func _ready() -> void:
	detection_component.entity_in_range.connect(add_entity)
	detection_component.entity_out_of_range.connect(remove_entity)

func _process(_delta: float) -> void:
	pass

func add_entity(entity: Entity) -> void:
	var was_empty := entities_in_range.is_empty()
	entities_in_range.append(entity)
	if was_empty:
		enemy_found.emit()

func remove_entity(entity: Entity) -> void:
	entities_in_range.erase(entity)

func calculate_distance(target: Entity) -> float:
	return get_parent().global_position.distance_to(target.global_position)

func pick_closest() -> Entity:
	clean()
	if entities_in_range.is_empty():
		return null
	var closest_entity: Entity = entities_in_range[0] # first entity
	var closest_distance = calculate_distance(closest_entity)
	for entity in entities_in_range:
		var distance = calculate_distance(entity)
		if distance < closest_distance:
			closest_entity = entity
	return closest_entity

func calculate_health(target: Entity) -> float:
	return target.health_component.current_health
	
func pick_weakest() -> Entity:
	clean()
	if entities_in_range.is_empty():
		return null
	var weakest_entity = entities_in_range[0]
	var weakest_health = calculate_health(weakest_entity)
	for entity in entities_in_range:
		var health: float = calculate_health(entity)
		if health < weakest_health:
			weakest_entity = entity
	return weakest_entity
	
func clean():
	for entity in entities_in_range:
		if entity.health_component.current_health <= 0:
			remove_entity(entity)
