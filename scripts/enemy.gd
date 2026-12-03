class_name Enemy
extends CharacterBody2D

@onready var state_machine: StateMachine = $StateMachine
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var health_component: HealthComponent = $HealthComponent
@onready var attack_component: AttackComponent = $AttackComponent

const SPEED: float = 25.0
const RUNNING_SPEED_MULTIPLIER: int = 3

func _ready() -> void:
	state_machine.start()

func move():
	move_and_slide()
