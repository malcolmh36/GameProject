extends CanvasLayer

@export var battlefield_scene : PackedScene

func _input(event):
	if event.is_action_pressed("Place"):
		get_tree().change_scene_to_packed(battlefield_scene)
