extends ProgressBar

func decrease_health(amount_hp:int) -> void:
	value -= amount_hp
	if value <= 0:
		get_tree().call_deferred("change_scene_to_file", "res://scenes/game_over.tscn")
		
