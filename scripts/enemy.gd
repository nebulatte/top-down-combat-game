class_name Enemy
extends Entity

const SPEED: float = 25.0
const RUNNING_SPEED_MULTIPLIER: int = 2

func _ready() -> void:
	state_machine.start()
	health_component.died.connect(_on_death)

func move():
	move_and_slide()

func _on_death(source: Node):
	print(display_name, " died from ", source.display_name)
	queue_free()
