extends Area3D

@export var max_health: int = 100
var current_health: int

signal received_damage(amount: int)
signal died

func _ready() -> void:
	current_health = max_health

func take_damage(amount: int) -> void:
	current_health -= amount
	received_damage.emit(amount)
	if current_health > 0: return
	died.emit()

func _on_area_entered(shooter) -> void:
	print("taking damage")
	if shooter == null: return
	take_damage(shooter.damage)
