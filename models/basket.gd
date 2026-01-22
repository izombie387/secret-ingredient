extends RigidBody3D

signal reset
var to_reset = false
var starting_transform = null

func _ready() -> void:
	starting_transform = transform

func reset_pos():
	to_reset = true
	$Anim.play("reset")

func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	if to_reset:
		state.transform = starting_transform
		linear_velocity = Vector3.ZERO
		angular_velocity = Vector3.ZERO
		reset.emit()
		to_reset = false
