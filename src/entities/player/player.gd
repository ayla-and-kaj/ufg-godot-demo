extends Node

@export var movement: CharacterBody3D
@export var camera: Camera3D
@export var synchronizer: MultiplayerSynchronizer

var local_player: bool = false

func _ready() -> void:
	check_local_player()

func _physics_process(delta: float) -> void:
	if not local_player: return
	movement.handle_movement(delta)

func check_local_player() -> void:
	var id = multiplayer.get_unique_id()
	local_player = name == str(id)
	
	print(local_player)
	
	if not local_player:
		camera.queue_free()
	
	var player_id = int(name)
	synchronizer.set_multiplayer_authority(player_id)
	movement.set_multiplayer_authority(player_id)
	
