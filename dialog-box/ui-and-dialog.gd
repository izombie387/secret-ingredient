extends Control


@onready var order_label: RichTextLabel = $"Orders/Dialog-box/Label"
@onready var feedback_label: RichTextLabel = $"CustomerFeedback/Dialog-box/Label"
var regex = RegEx.new()


func _ready() -> void:
	$Orders.hide()
	$CustomerFeedback.hide()


func display_order(order) -> void:
	$Orders.show()
	$CustomerFeedback.hide()
	order_label.text = color_text(
		order["dialog"], Globals.keywords)


func shipping():
	$Orders.hide()


func display_results(results):
	$CustomerFeedback.show()
	var required_left = results["required_left"]
	var extras = results["extras"]
	var found_secret = results["found_secret"]
	var text = ""
	if required_left.size() > 0:
		text += "Hey! I'm missing my %s." % required_left[0]
	elif extras.size() > 0:
		text += "Hey, I didn't ask for a %s" % extras[0]
	else:
		text += "Thanks! You got all my order!"
		if found_secret:
			text += "\nYou even threw in a %s, my favorite!" % found_secret
	
	feedback_label.text = color_text(text, Globals.keywords)
	
	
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
