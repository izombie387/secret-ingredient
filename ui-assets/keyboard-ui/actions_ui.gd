@tool
extends CenterContainer

@export var max_border: int = 4
@export var disabled_color: Color = Color(0.635, 0.635, 0.635, 1.0)
@export_tool_button(	
	"build_keys") var build_keys_action = tool_create_keys
var key_scene = load("res://ui-assets/keyboard-ui/key.tscn")
var key_stylebox = preload("res://ui-assets/keyboard-ui/key_stylebox.tres")
var keys = {}


func tool_create_keys() -> void:
	print("creating keys")
	var rows = [$Rows/Top, $Rows/Middle, $Rows/Bottom]
	for row in rows:
		for child in row.get_children():
			child.free()
			
	var letters = [
		"QWERTYUIOP",
		"ASDFGHJKL",
		"ZXCVBNM",
	]
	for i in rows.size():
		for j in letters[i].length():
			var panel: Panel = key_scene.instantiate()
			var stylebox: StyleBoxFlat = key_stylebox.duplicate()
			
			var h_progress = (j + 0.5) / letters[i].length()
			var v_progress = (i + 0.5) / rows.size()
			stylebox.border_width_left = lerp(0, max_border, h_progress)
			stylebox.border_width_right = lerp(0, max_border, 1.0 - h_progress)
			stylebox.border_width_top = lerp(0, max_border, v_progress)
			stylebox.border_width_bottom = lerp(0, max_border, 1.0 - v_progress)
			
			panel.add_theme_stylebox_override("panel", stylebox)
			
			var label = panel.get_node("Label")
			label.text = letters[i][j]
			
			panel.name = letters[i][j]
			rows[i].add_child(panel)
			panel.owner = self

func _ready() -> void:
	for row in $Rows.get_children():
		for panel in row.get_children():
			keys[panel.name] = panel
			if not panel.name in Globals.unlocked:
				var label: Label = panel.get_node("Label")
				label.add_theme_color_override(
						"font_color", disabled_color)
