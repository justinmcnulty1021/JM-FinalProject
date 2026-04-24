extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		body.battery_life = min(body.battery_life + 5, 100)
		body.health_bar.value = body.battery_life
		$AudioStreamPlayer2D.play()
		var audio = $AudioStreamPlayer2D
		remove_child(audio)
		get_tree().root.add_child(audio)
		audio.finished.connect(audio.queue_free)
		
		if get_parent().has_method("spawn_battery"):
				get_parent().spawn_battery()
				
		queue_free()
