extends CharacterBody2D

var battery_life = 60
@onready var health_bar = $CanvasLayer/Healthbar
@onready var timer = $Health

func _ready():
	health_bar.max_value = 60
	health_bar.value = 60
	timer.timeout.connect(_on_battery_tick)
	
func _on_battery_tick():
	if battery_life > 0:
		battery_life -= 1
		health_bar.value = battery_life
		if battery_life == 12:
			$AudioStreamPlayer2D.play()
	else: 
		var final_score = get_parent().score
		GameManager.last_score = final_score
		get_tree().change_scene_to_file("res://GameOverScreen.tscn")

@export var speed = 400.0

func _physics_process(_delta):
	
	var input_direction = Vector2.ZERO
	
	
	if Input.is_physical_key_pressed(KEY_UP):
		input_direction.y -= 1
	if Input.is_physical_key_pressed(KEY_DOWN):
		input_direction.y += 1
	if Input.is_physical_key_pressed(KEY_LEFT):
		input_direction.x -= 1
	if Input.is_physical_key_pressed(KEY_RIGHT):
		input_direction.x += 1
		
	
	if input_direction.length() > 0:
		input_direction = input_direction.normalized()
	
	
	velocity = input_direction * speed
	move_and_slide()
