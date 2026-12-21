class_name Entity
extends CharacterBody2D

enum Faction { PLAYER, ENEMY, NEUTRAL }
@export var faction: Faction = Faction.NEUTRAL # Default faction: Neutral
@export var display_name: String = "Entity" # Default name: Entity
@export var speed: float = 25.0
@export var run_speed_multiplier: float = 2.0

@onready var state_machine: StateMachine = $StateMachine
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var health_component: HealthComponent = $HealthComponent
@onready var attack_component: AttackComponent = $AttackComponent
@onready var detection_component: DetectionComponent = $DetectionComponent
@onready var reach_component: ReachComponent = $ReachComponent
@onready var health_label: Label = $Label

func _ready() -> void:
	state_machine.start()
	health_component.health_changed.connect(change_health_label)
	change_health_label(health_component.current_health, health_component.max_health)

func move():
	move_and_slide()

func change_health_label(current_health: float, max_health: float):
	health_label.text = "%.2f / %.2f" % [current_health, max_health]

func follow_enemy(target: Entity):
	if !target:
		return
	var direction = target.global_position - global_position
	if direction.length() > 25:
		velocity = direction.normalized() * speed * run_speed_multiplier
