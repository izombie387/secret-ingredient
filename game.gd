extends Node3D

@onready var basket: RigidBody3D = $basket
@onready var drop_point: Marker3D = $DropPoint
@onready var dialog_ui: Control = $UI/DialogUI
@onready var tree: SceneTree = get_tree()
@onready var sfx: AudioStreamPlayer = $Sfx

@export var basket_check_delay: = 3.0
@export var display_feedback_delay: = 1.5
@export var after_feedback_delay: = 2.0
@export_range(0.0,180.0,1.0) var basket_spin = 20.0
var dropped = {}
var current_order = null
var phase: Phase
enum Phase {SHIPPING, FEEDBACK, BOXING}


func _ready() -> void:
	basket.body_entered.connect(_on_basket_collision)
	next_order()


func _on_basket_collision(_body):
	if phase == Phase.BOXING:
		sfx.play_sfx("collision")


func next_order():
	var spin = deg_to_rad(basket_spin)
	basket.reset_pos()
	await basket.reset
	basket.angular_velocity.z = randf_range(-spin, spin)
	basket.angular_velocity.x = randf_range(-spin, spin)
	current_order = Globals.get_order()
	dialog_ui.display_order(current_order)
	phase = Phase.BOXING


func capture_fruit():
	var sc: ShapeCast3D = $basket/ShapeCast3D
	sc.force_shapecast_update()
	var fruits = []
	for i in sc.get_collision_count():
		var c = sc.get_collider(i)
		if c in dropped:
			fruits.append(dropped[c])
	return fruits


func check_basket(fruits, required, secret):
	var required_left = required.duplicate()
	var extras = []
	var found_secret = null
	for fruit in fruits:
		if fruit in required:
			required_left.erase(fruit)
		elif fruit in secret:
			found_secret = fruit
		else:
			extras.append(fruit)
	return {
		"required_left": required_left,
		"extras": extras,
		"found_secret": found_secret
	}


func drop_fruit(fruit_name: String):
	sfx.play_sfx("drop_fruit")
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
	await tree.create_timer(basket_check_delay).timeout
	detector.screen_exited.connect((func(fr): 
		fr.queue_free()
		dropped.erase(f)
	).bind((f)))
	dropped[f] = fruit_name
	
	
func ship_box():
	if phase != Phase.BOXING:
		return
	phase = Phase.SHIPPING
	sfx.play_sfx("convey")
	dialog_ui.shipping()
	$AnimationPlayer.play("convey")
	await tree.create_timer(1.0).timeout
	var shipped_fruit = capture_fruit()
	var results = check_basket(
		shipped_fruit, 
		current_order["required"], 
		current_order["secret"],
	)
	await tree.create_timer(display_feedback_delay).timeout
	dialog_ui.display_results(results)
	await tree.create_timer(after_feedback_delay).timeout
	phase = Phase.FEEDBACK
	

func _input(event: InputEvent) -> void:
	if event is InputEventKey\
			and event.pressed and not event.is_echo():
		match event.keycode:
			KEY_R:
				tree.reload_current_scene()
			KEY_SPACE:
				match phase:
					Phase.BOXING:
						ship_box()
					Phase.FEEDBACK:
						next_order()
			_:
				if event.keycode in Globals.key_map:
					drop_fruit(Globals.key_map[event.keycode])
