extends Node3D

@onready var sc: ShapeCast3D = $ShapeCast3D


func cast():
	#sc.target_position = $Marker3D.position
	sc.force_shapecast_update()
	var frac = sc.get_closest_collision_safe_fraction()
	print(frac)

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		match event.keycode:
			KEY_SPACE:
				cast()
