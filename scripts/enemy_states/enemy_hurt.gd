class_name EnemyHurt
extends State

@export var timer: float = 0.1
var time_left: float = timer

func _ready() -> void:
	pass

func enter() -> void:
	print("enemy entered hurt state")
	time_left = timer
	entity.health_component.invulnerable = true
	entity.sprite.play("hurt")
	

func update(delta: float) -> void:
	time_left -= delta
	if time_left <= 0:
		entity.decide_next_state()

func physics_update(delta: float) -> void:
	pass

func exit() -> void:
	entity.health_component.invulnerable = false
