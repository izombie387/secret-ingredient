extends Node3D

@onready var drop_point: Marker3D = $DropPoint
var dropped = {}


func _ready() -> void:
	var s = 5.0
	$basket.angular_velocity.z = randf_range(-s,s)


func capture_fruit():
	var sc: ShapeCast3D = $basket/ShapeCast3D
	sc.force_shapecast_update()
	var fruits = []
	for i in sc.get_collision_count():
		var c = sc.get_collider(i)
		if c in dropped:
			fruits.append(dropped[c])
	return fruits
	

func drop_fruit(fruit_name: String):
	var scene = Globals.keywords[fruit_name]["scene"]
	var f = scene.instantiate()
	add_child(f)
	var rand_dir = Vector3(randf(),randf(),0)
	f.position = drop_point.position + rand_dir
	f.rotate_x(deg_to_rad(randi()%20-10))
	f.rotate_y(deg_to_rad(randi()%20-10))
	f.rotate_z(deg_to_rad(randi()%20-10))
	var detector = VisibleOnScreenNotifier3D.new()
	detector.aabb = AABB(Vector3.ZERO, Vector3.ONE * 4.0)
	f.add_child(detector)
	await get_tree().create_timer(1.0).timeout
	detector.screen_exited.connect((func(fr): 
		fr.queue_free()
		dropped.erase(f)
	).bind((f)))
	dropped[f] = fruit_name
	

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		match event.keycode:
			KEY_R:
				get_tree().reload_current_scene()
			KEY_A:
				drop_fruit("apple")
			KEY_B:
				drop_fruit("banana")
			KEY_L:
				drop_fruit("lemon")
			KEY_SPACE:
				$AnimationPlayer.play("convey")
				print(capture_fruit())
