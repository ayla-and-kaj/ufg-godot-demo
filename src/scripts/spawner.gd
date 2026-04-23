extends MultiplayerSpawner

@export var players_node: Node
@export var player_scene: PackedScene

func _ready() -> void:
	if not multiplayer.is_server(): return
	multiplayer.peer_connected.connect(func (id):
		if id == 1: return
		spawn_player(id)
	)
	multiplayer.peer_disconnected.connect(remove_player)

func _on_root_on_start() -> void:
	if not multiplayer.is_server(): return
	spawn_player(multiplayer.get_unique_id())

func spawn_player(id: int) -> void:
	if players_node.get_node_or_null(str(id)): return
	var player = player_scene.instantiate()
	player.name = str(id)
	players_node.add_child(player, true)

func remove_player(id: int) -> void:
	var player = players_node.get_node_or_null(str(id))
	if not player: return
	player.queue_free()
