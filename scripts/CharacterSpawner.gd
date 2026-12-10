extends Node2D

signal spawn_limit_reached
@export var air_unit: PackedScene = preload("res://scenes/air_unit.tscn")
@export var ground_unit: PackedScene = preload("res://scenes/ground_unit.tscn")


var max_units = 6
var spawned_units: Array[Node] = []

func _ready() -> void:
	$LightGreenZone.input_event.connect(_on_zone_input_event.bind(air_unit))
	$DarkGreenZone.input_event.connect(_on_zone_input_event.bind(ground_unit))
	
func _on_zone_input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int,unit_scene: PackedScene) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if spawned_units.size() >= max_units:
			spawn_limit_reached.emit()
			return
		var character = unit_scene.instantiate()
		character.global_position = get_global_mouse_position()
		add_child(character)
		spawned_units.append(character)
		
		
