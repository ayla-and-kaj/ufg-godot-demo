extends Node

@export var ip_address: String = "localhost"
@export var port: int = 7777
@export var max_players: int = 4
@export var interface: HBoxContainer

signal on_start()

func start_server() -> void:
	var peer = ENetMultiplayerPeer.new()
	peer.create_server(port, max_players)
	multiplayer.multiplayer_peer = peer
	start_session()

func start_client() -> void:
	var peer = ENetMultiplayerPeer.new()
	peer.create_client(ip_address, port)
	multiplayer.multiplayer_peer = peer
	start_session()
	
func start_session() -> void:
	interface.hide()
	on_start.emit()
