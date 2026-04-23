extends Node3D

@export var player: AnimationPlayer

const ANIMATION = "Take 001"

func _ready() -> void:
	player.play(ANIMATION)
	var animation = player.get_animation(ANIMATION)
	animation.loop_mode = (Animation.LOOP_LINEAR)
