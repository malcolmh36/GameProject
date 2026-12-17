extends Path2D

var timer = 10
var countdown_timer = 30
var spawn_time = 3
var deplete = 5
var countdown_finished = false
var max_enemies = 20
var spawned_enemies: Array[Node] = []

signal timer_update

@onready var hp = $"../PlayerBase/ProgressBar"

var follower = preload("res://scenes/EnemyFollower.tscn")

func _ready() -> void:
	add_to_group("enemy_spawner")
	
func skip_countdown() -> void:
	if countdown_finished:
		return
	countdown_timer = 0.0
	countdown_finished = true
	timer = spawn_time
	timer_update.emit(0.0)
	spawn_enemy()
	
func _process(delta: float) -> void:
	if not countdown_finished:
		countdown_timer -= delta
		timer_update.emit(countdown_timer)
		if countdown_timer <= 0:
			countdown_finished = true
			spawn_enemy()
			timer = spawn_time
	else:
		timer -= delta
		if timer <= 0:
			spawn_enemy()
			timer = spawn_time
			
func spawn_enemy() -> void:
	if spawned_enemies.size() >= max_enemies:
			return
	var new_follower = follower.instantiate()
	add_child(new_follower)
	spawned_enemies.append(new_follower)
	new_follower.tree_exiting.connect(hp.decrease_health.bind(deplete))
	
