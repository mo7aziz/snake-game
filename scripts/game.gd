class_name Game
extends Node2D

@onready var head: Head = $Head
@onready var bounds: Bounds = $Bounds
@onready var spawner: Spawner = $Spawner

const HUD_scene: PackedScene = preload("res://scenes/hud.tscn")
var hud : HUD

var time_between_moves : float = 1000.0
var time_since_last_move : float = 0.0
var speed : float = 2000.0
var grid_size : int = 16

var move_direction : Vector2 = Vector2.RIGHT
var new_move_direction : Vector2 = Vector2.RIGHT

var snake_parts : Array[SnakePart] = []

var score : int = 0
var high_score : int

func _ready() -> void:
	head.apple_eat.connect(_on_apple_eat)
	head.collided_with_my_body.connect(_on_collided_with_my_body)
	spawner.body_added.connect(_on_body_added)
	spawner.spawn_apple()
	
	snake_parts.push_back(head)
	
	load_high_score()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_up") && move_direction != Vector2.DOWN:
		new_move_direction = Vector2.UP
	elif Input.is_action_just_pressed("ui_down") && move_direction != Vector2.UP:
		new_move_direction = Vector2.DOWN
	elif Input.is_action_just_pressed("ui_right") && move_direction != Vector2.LEFT:
		new_move_direction = Vector2.RIGHT
	elif Input.is_action_just_pressed("ui_left") && move_direction != Vector2.RIGHT:
		new_move_direction = Vector2.LEFT

func _physics_process(delta: float) -> void:
	time_since_last_move += delta * speed
	if time_since_last_move >= time_between_moves:
		update_snake()
		time_since_last_move = 0

func update_snake() -> void:
	move_direction = new_move_direction
	var new_position : Vector2 = head.position + move_direction * grid_size
	new_position = bounds.return_to_map_vector(new_position)
	head.move_to(new_position)
	
	for i in range(1, snake_parts.size(), 1):
		snake_parts[i].move_to(snake_parts[i - 1].last_position)
	
func _on_apple_eat() -> void:
	spawner.call_deferred("spawn_apple")
	spawner.call_deferred("spawn_body", snake_parts[snake_parts.size() - 1].last_position)
	speed += 500.0
	score += 1

func _on_body_added(body : Body):
	snake_parts.push_back(body)

func _on_collided_with_my_body() -> void:
	if not hud:
		hud = HUD_scene.instantiate()
		add_child(hud)
		hud.set_score(score)
		if score > high_score:
			high_score = score
			save_high_score()
		hud.set_high_score(high_score)
		


const SAVE_PATH : String = "./data.data"

func save_high_score() -> void:
	var save_data := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	save_data.store_var(high_score)
	save_data.close()

func load_high_score() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		var save_data := FileAccess.open(SAVE_PATH, FileAccess.READ)
		high_score = save_data.get_var()
		save_data.close()
