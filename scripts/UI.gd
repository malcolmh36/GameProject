extends CanvasLayer

@onready var warning_label: Label = $MarginContainer3/MaxUnitAlert
@onready var spawn_alert_label: Label = $MarginContainer4/EnemySpawnAlert
@onready var skip_countdown_button: Button = $MarginContainer5/SkipCountdown
signal skip_button_pressed

var current_countdown: float = 0.0

func _ready() -> void:
	warning_label.visible = false

func _on_spawn_area_spawn_limit_reached() -> void:
	warning_label.visible = true
	await get_tree().create_timer(2.0).timeout
	warning_label.visible = false


func _on_path_2d_timer_update(countdown_timer: float) -> void:
	current_countdown = countdown_timer
	if current_countdown <= 0.0 :
		spawn_alert_label.visible = false
		
	spawn_alert_label.text = "Enemies will spawn in: " + str(ceili(current_countdown))
	if current_countdown <= 3.0:
		spawn_alert_label.add_theme_color_override("font_color", Color.RED)
	else:
		spawn_alert_label.add_theme_color_override("font_color", Color.WHITE)

func _on_button_pressed() -> void:
	current_countdown = 0.0
	spawn_alert_label.visible = false
	skip_countdown_button.visible = false
	get_tree().call_group("enemy_spawner", "skip_countdown")
	
