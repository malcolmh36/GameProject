extends CanvasLayer

@onready var warning_label: Label = $MarginContainer3/MaxUnitAlert
@onready var spawn_alert_label: Label = $MarginContainer4/EnemySpawnAlert

func _ready() -> void:
	warning_label.visible = false

func _on_spawn_area_spawn_limit_reached() -> void:
	warning_label.visible = true
	await get_tree().create_timer(2.0).timeout
	warning_label.visible = false


func _on_path_2d_timer_update(countdown_timer: float) -> void:
	if countdown_timer <= 0.0 :
		spawn_alert_label.visible = false
		
	spawn_alert_label.text = "Enemies will spawn in: " + str(ceili(countdown_timer))
	if countdown_timer <= 3.0:
		spawn_alert_label.add_theme_color_override("font_color", Color.RED)
	else:
		spawn_alert_label.add_theme_color_override("font_color", Color.WHITE)
