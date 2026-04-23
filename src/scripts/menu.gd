extends Control

@export var network_node: Node

func _on_server_pressed() -> void:
	network_node.start_server()

func _on_client_pressed() -> void:
	network_node.start_client()
