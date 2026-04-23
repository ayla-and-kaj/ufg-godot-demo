extends Camera3D

@export var target: NodePath
@export var distance: float = 3.5
@export var height: float = 0.0
@export var pitch: float = -20.0
@export var target_offset_y: float = 1.0
@export var lerp_speed: float = 5.0

var target_node: CharacterBody3D
var smoothed_position: Vector3
var smoothed_target: Vector3

func _ready() -> void:
	target_node = get_node(target)
	smoothed_position = global_position
	smoothed_target = global_position

func _physics_process(delta: float) -> void:
	if not target_node:
		return

	var pitch_rad = deg_to_rad(pitch)
	var local_offset = Vector3(0, distance * -sin(pitch_rad) + height, distance * cos(pitch_rad))

	var offset = target_node.quaternion * local_offset

	var desired_position = target_node.global_position + offset
	var desired_target = target_node.global_position + Vector3(0, target_offset_y, 0)

	smoothed_position = smoothed_position.lerp(desired_position, lerp_speed * delta)
	smoothed_target = smoothed_target.lerp(desired_target, lerp_speed * delta)

	global_position = smoothed_position
	look_at(smoothed_target, Vector3.UP)
