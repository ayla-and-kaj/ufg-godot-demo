extends CharacterBody3D

const MAX_SPEED = 5.0
const TURN_SPEED = 2.0
const DAMP_FACTOR = 0.5

var current_velocity: float = 0.0
var direction: Vector2

func handle_input() -> void:
	direction = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")


func handle_movement(delta: float) -> void:
	var target_velocity = -direction.y * MAX_SPEED
	current_velocity = damp(current_velocity, target_velocity, DAMP_FACTOR, delta)

	velocity = -transform.basis.z * current_velocity

	var turn_speed = TURN_SPEED if abs(current_velocity) > 0.5 else TURN_SPEED / 2.0
	rotate_y(-direction.x * turn_speed * delta)

	move_and_slide()

func damp(current: float, target: float, lambda: float, delta: float) -> float:
	return lerp(current, target, 1.0 - exp(-lambda * delta))
