extends Node2D

signal spawn_limit_reached
@export var air_unit: PackedScene = preload("res://scenes/air_unit.tscn")
@export var ground_unit: PackedScene = preload("res://scenes/ground_unit.tscn")

var max_units = 6
var spawned_units: Array[Node] = []

func _ready() -> void:
	$LightGreenZone.input_event.connect(_on_zone_input_event.bind(air_unit))
	$DarkGreenZone.input_event.connect(_on_zone_input_event.bind(ground_unit))
	
func _on_zone_input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int, unit_scene: PackedScene) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if spawned_units.size() >= max_units:
			spawn_limit_reached.emit()
			return
		var character = unit_scene.instantiate()
		character.global_position = get_global_mouse_position()
		add_child(character)
		spawned_units.append(character)
		character.tree_exiting.connect(func(): spawned_units.erase(character))
		
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and spawned_units.size() > 0:
		var target_unit = spawned_units[0]
		if not is_instance_valid(target_unit) or target_unit.is_queued_for_deletion():
			return
		var health_bar = target_unit.get_node_or_null("Sprite2D/UnitHealth") 
		if health_bar:
			health_bar.value -= 25
			print("Unit HP: ", health_bar.value)
			
			if health_bar.value <= 0:
				target_unit.queue_free()
