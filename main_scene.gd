extends Node2D

@onready var score_label = $CanvasLayer/Score
@onready var score_timer = $CanvasLayer/Timer
var score: int = 0

func _on_score_timer_timeout() -> void:
	score += 1
	score_label.text = "Score: " + str(score)

@export var battery_scene: PackedScene = preload("res://Battery/BatteryScene.tscn")

func _ready():
	spawn_battery()
	
func spawn_battery():
	
	var spawn_pos = Vector2.ZERO
	var valid_position = false
	
	while !valid_position:
		var random_x = randf_range(-1400, 1400)
		var random_y = randf_range(-900, 900)
		spawn_pos = Vector2(random_x, random_y)
		
		if is_spot_empty(spawn_pos):
			valid_position = true
			
	if valid_position:
		var new_battery = battery_scene.instantiate()
		new_battery.position = spawn_pos
		add_child(new_battery)
		
	
func is_spot_empty(pos: Vector2) -> bool:
	var space_state = get_world_2d().direct_space_state
	var query = PhysicsShapeQueryParameters2D.new()

	var circle = CircleShape2D.new()
	circle.radius = 35
	query.shape = circle
	query.transform = Transform2D(0, pos)
	query.collision_mask = 1
	var result = space_state.intersect_shape(query)
	return result.is_empty()
