class_name ReachComponent
extends Node

signal enemy_found

@export var parent: Entity
@export var detection_component: DetectionComponent

var entities_in_range: Array[Entity]

func _ready() -> void:
	detection_component.entity_in_range.connect(add_entity)
	detection_component.entity_out_of_range.connect(remove_entity)

func _process(_delta: float) -> void:
	pass

func add_entity(entity: Entity) -> void:
	if entity in entities_in_range:
		return
	var was_empty := entities_in_range.is_empty()
	var died := remove_entity.bind(entity)
	if not entity.tree_exiting.is_connected(died):
		# removes itself from the list when queue'd free
		entity.tree_exiting.connect(died)
	entities_in_range.append(entity)
	if was_empty:
		if parent is Player:
			print("first enemy found")
		enemy_found.emit()

func remove_entity(entity: Entity) -> void:
	entities_in_range.erase(entity)

func get_allies() -> Array[Entity]:
	var placeholder: Array[Entity]
	for entity in entities_in_range:
		if entity.faction == parent.faction:
			placeholder.append(entity)
	return placeholder

func get_enemies() -> Array[Entity]:
	var placeholder: Array[Entity]
	for entity in entities_in_range:
		if entity.faction != parent.faction:
			placeholder.append(entity)
	return placeholder

func get_faction(faction: Entity.Faction) -> Array[Entity]:
	var placeholder: Array[Entity] = []
	for entity in entities_in_range:
		if entity.faction == faction:
			placeholder.append(entity)
	return placeholder

func calculate_distance(target: Entity) -> float:
	return get_parent().global_position.distance_to(target.global_position)

func pick_closest() -> Entity:
	var copy := entities_in_range.duplicate()
	if entities_in_range.is_empty():
		return null
	var closest_entity: Entity = entities_in_range[0] # first entity
	var closest_distance = calculate_distance(closest_entity)
	for entity in copy:
		var distance = calculate_distance(entity)
		if distance < closest_distance:
			closest_entity = entity
			closest_distance = distance
	return closest_entity

func calculate_health(target: Entity) -> float:
	return target.health_component.current_health
	
func pick_weakest() -> Entity:
	var copy := entities_in_range.duplicate()
	if entities_in_range.is_empty():
		return null
	var weakest_entity = entities_in_range[0]
	var weakest_health = calculate_health(weakest_entity)
	for entity in copy:
		var health: float = calculate_health(entity)
		if health < weakest_health:
			weakest_entity = entity
			weakest_health = health
	return weakest_entity
	
func pick_optimal():
	var copy := entities_in_range.duplicate()
	if entities_in_range.is_empty():
		return null
	var optimal_entity = pick_closest()
	for entity in copy:
		var closest := pick_closest()
		var weakest := pick_weakest()
		if closest == entity and weakest == entity:
			optimal_entity = entity
	return optimal_entity
