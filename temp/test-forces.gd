extends RigidBody2D

@onready var a_offset = $markerA.position
@onready var b_offset = $markerB.position
@export var strength = 100.0

func _physics_process(_delta: float) -> void:
	get_orphan_node_ids()
	print_orphan_nodes()
	if Input.is_key_pressed(KEY_SPACE):
		apply_force(
			transform.x * strength, 
			transform.y * a_offset)
		apply_force(
			-transform.x * strength, 
			transform.y * b_offset)
