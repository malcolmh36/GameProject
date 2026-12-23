extends Node2D
var damage: int = 15
var attack_cooldown = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_detection_range_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemies"):
		var enemy_root = area.get_parent()
		enemy_root.take_damage(damage)
			
