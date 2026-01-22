extends GraphEdit

func _ready() -> void:
	var line_edit = $GraphNode/LineEdit
	line_edit.text = "test0000"
	print(line_edit.text)
