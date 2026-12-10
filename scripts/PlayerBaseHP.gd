extends ProgressBar

var amount: int
func decrease_bar(amount) -> void:
	value -= amount
	if value <= 0:
		get_tree().call_deferred("change_scene_to_file", "res://scenes/game_over.tscn")
		
