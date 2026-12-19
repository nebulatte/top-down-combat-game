class_name Entity
extends CharacterBody2D

# Default name: Entity
# Can be changed in the inspector of its child nodes
@export var display_name: String = "Entity"

@onready var state_machine: StateMachine = $StateMachine
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var health_component: HealthComponent = $HealthComponent
@onready var attack_component: AttackComponent = $AttackComponent
@onready var detection_component: DetectionComponent = $DetectionComponent
@onready var reach_component: ReachComponent = $ReachComponent

func move():
	move_and_slide()
