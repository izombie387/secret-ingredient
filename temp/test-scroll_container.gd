extends Node2D

@onready var debug_rect: ColorRect = $"debug-rect"
var weak
var seconds=0
@onready var box: TextureRect = $"../SubViewportContainer/SubViewport/TextureRect"


func _ready() -> void:
	var t = create_tween()
	t.tween_method(func(a):
		box.size.x = a
		queue_redraw(), 500, 50, 5)
	#var t=CircleShape2D.new()
	#weak = weakref(t)
	#create_tween().tween_property(t, "radius", 5, 2)


#func _process(delta: float) -> void:
	#print(weak.get_ref())
	#print(seconds)
	#seconds += delta

func sum(value, to_add, accuracy):
	var r = RigidBody2D.new()
	r.can_sleep = false
	debug_rect.reparent(r)
	r.position.y = value
	var g = ProjectSettings.get_setting("physics/2d/default_gravity")
	var gravity_required = (2.0 * to_add) / (g * pow(accuracy, 2))
	r.gravity_scale = gravity_required * 1.05
	add_child(r)
	var ticks = 0
	var ticks_per_second = Engine.get_physics_ticks_per_second()
	var tree = get_tree()
	while ticks < accuracy * ticks_per_second:
		await tree.physics_frame
		ticks += 1
	var result = r.position.y
	r.queue_free()
	return result
