extends PanelContainer

@onready var label: RichTextLabel = $"Dialog-box/Label"
var regex = RegEx.new()


func _ready() -> void:
	print("\abeep")
	label.text = color_text(label.text, Globals.keywords)
	print("colored text")


func color_text(text, words) -> String:
	for keyword in words:
		regex.compile("(?i)\\b%ss?\\b" % keyword)
		var hex_color = words[keyword]["color"].to_html()
		text = regex.sub(
			text, 
			"[color=%s]${0}[/color]" % hex_color, 
			true,
		)
	return text
