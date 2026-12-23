extends PathFollow2D

signal reached_end

@export var speed = 100

func _process(delta: float) -> void:
		progress += speed * delta
	
		if not loop and progress_ratio >= 1.0:
			reached_end.emit()
			queue_free()
			
		
