extends ProgressBar

func decrease_health(amount:int) -> void:
	value -= amount
	if value <= 0:
		get_tree().call_deferred("change_scene_to_file", "res://scenes/game_over.tscn")
		
