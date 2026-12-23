extends RayCast3D

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		var collider := get_collider()
		if collider is InteractArea:
			collider.trigger()
