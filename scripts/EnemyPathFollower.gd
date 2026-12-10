extends PathFollow2D

@export var speed = 100

func _process(delta: float) -> void:
		progress += speed * delta
	
		if not loop and progress_ratio >= 1.0:
			queue_free()
			
		
