extends PanelContainer

func _on_visibility_changed() -> void:
	if visible:
		$Anim.play("show")
	else:
		$Anim.play("hide")
