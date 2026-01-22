extends Node

@onready var key_map = build_key_map(keywords)
var keywords = {
	"apple": {
		"color": Color(1.0, 0.0, 0.0, 1.0),
		"scene": load("res://apple.tscn"),
		"secret": ["core", "crisp", "orchard",],
		"key": KEY_A,
	},
	"banana": {
		"color": Color(1.0, 0.91, 0.173, 1.0),
		"scene": load("res://banana.tscn"),
		"secret": ["peel", "slip", "bunch", "split",],
		"key": KEY_B,
	},
	"cherry": {
		"color": Color(0.58, 0.0, 0.0, 1.0),
		"scene": load("res://models/cherry.tscn"),
		"secret": "pit",
		"key": KEY_C,
	},
	"lemon": {
		"color": Color(0.949, 1.0, 0.067, 1.0),
		"scene": load("res://models/lemon.tscn"),
		"secret": ["sour", "zest",],
		"key": KEY_L,
	},
	"pineapple": {
		"color": Color(0.6, 0.663, 0.0, 1.0),
		"scene": load("res://models/pineapple.tscn"),
		"secret": ["spikey", "crown", "upside-down", "tropical",],
		"key": KEY_P,
	},
	"watermelon": {
		"color": Color(0.333, 0.697, 0.588, 1.0),
		"scene": load("res://models/watermelon.tscn"),
		"secret": ["striped", "rind", "seed", "picnic",],
		"key": KEY_W,
	},
}

var orders = {
	0: {
		"dialog": 
			"Hi, could you make me a basket for my "+
			"friend Rachel? She loves apples and bananas "+
			"even though she can be sour at times. -Sam",
		"required": ["apple","banana"],
		"secret": "lemon",
	},
	1: {
		"dialog":
			"Just need a box of cherry for my "+
			"sister. She's going offroading and loves "+
			"to peel out!",
		"required": ["cherry"],
		"secret": "banana",
	},
	2: {
		"dialog": "I need some lemons to make lemon water "+
			"please! I just love drinking it on a "+
			"crisp morrning.",
		"required": ["lemon"],
		"secret": "apple",
	},
	3: {
		"dialog":
			"I'm ordering bananas. I like to watch "+
			"'The Pit' while I eat one!",
		"required": ["banana"],
		"secret": "cherry",
	},
	4: {
		"dialog":
			"One watermelon please!. I like to watch "+
			"'The Pit' while I eat one!",
		"required": ["watermelon"],
		"secret": "cherry",
	},
}
var unlocked = [
	"Ship", "A"
]


func build_key_map(dict):
	var map = {}
	for fruit in dict:
		var key = dict[fruit]["key"]
		map[key] = fruit
	return map


func get_order():
	var idx = randi() % orders.size()
	return orders[idx]
