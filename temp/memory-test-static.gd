extends Node

func _ready():
	print("=== Image Allocation Test ===")
	print("Before - Static: ", OS.get_static_memory_usage())
	print("Before - Static Peak: ", OS.get_static_memory_peak_usage())
	
	# Create large Image objects
	var images = []
	for i in range(10):
		var img = Image.create(2048, 2048, false, Image.FORMAT_RGB8)
		# Fill with data to ensure it's actually allocated
		img.fill(Color.WHITE)
		images.append(img)
	
	print("After allocation - Static: ", OS.get_static_memory_usage())
	print("After allocation - Static Peak: ", OS.get_static_memory_peak_usage())
	
	# Clear the array
	images.clear()
	
	print("After clear - Static: ", OS.get_static_memory_usage())
	print("After clear - Static Peak: ", OS.get_static_memory_peak_usage())
