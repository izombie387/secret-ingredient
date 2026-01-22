extends AudioStreamPlayer

var sounds = {
	"drop_fruit": {
		"stream": load("res://audio/sfx/pickupCoin.wav"),
		"volume": 1.0,
		"random": 0.05,
		"cooldown": -1.0,
	},
	"convey": {
		"stream": load("res://audio/sfx/conveyor-belt.wav"),
		"volume": 1.0,
		"random": 0.0,
		"cooldown": -1.0,
	},
	"collision": {
		"stream": load("res://audio/sfx/collision.wav"),
		"volume": 1.0,
		"random": 0.20,
		"cooldown": 0.75,
	},
}
var last_played = -1.0

func play_sfx(sound: String):
	var data = sounds[sound]
	var cooldown = data["cooldown"]
	if cooldown != -1.0:
		var t = Time.get_ticks_msec()
		var delta = t - last_played
		if cooldown * 1000.0 > delta:
			print("sfx cooldown")
			return
		last_played = t
	stream = data["stream"]
	volume_linear = data["volume"]
	var random = data["random"]
	var rand_pitch = randf_range(-random, random)
	pitch_scale = 1.0 + rand_pitch
	play()
