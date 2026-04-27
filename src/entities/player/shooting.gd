extends RayCast3D

@export var damage: int = 10
var is_shooting: bool = false

func handle_input() -> void:
	is_shooting = Input.is_action_just_pressed("shoot")
	if not is_shooting: return
	var target = get_collider()
	var target_path = target.get_path() if target else NodePath()
	shoot.rpc_id(1, target_path)

@rpc("any_peer", "call_local", "reliable")
func shoot(target_path: NodePath) -> void:
	handle_shooting(target_path)

func handle_shooting(target_path: NodePath) -> void:
	var target = get_node_or_null(target_path)
	print(target)
	if not target or not target.has_method("take_damage"): return
	print("damage")
	target.take_damage(damage)
