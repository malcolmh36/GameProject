extends Node2D

@export var max_health: int = 100
var health: int
var tower_hp

@onready var progress_bar: ProgressBar = $EnemyHealth

func _ready() -> void:
	health = max_health
	progress_bar.max_value = max_health
	progress_bar.value = health

func take_damage(amount: int) -> void:
	health -= amount
	progress_bar.value = health
	
	if health <= 0:
		get_parent().queue_free()
