class_name Spawner
extends Node2D

signal body_added(body: Body)

@export var bounds : Bounds
var grid_size : int = 16

var apple_scene : PackedScene = preload("res://scenes/apple.tscn")
var body_scene : PackedScene = preload("res://scenes/body.tscn")

func spawn_apple() -> void:
	var spawn_point : Vector2 = Vector2.ZERO
	spawn_point.x = randf_range(bounds.x_min + grid_size,bounds.x_max - grid_size)
	spawn_point.y = randf_range(bounds.y_min + grid_size,bounds.y_max - grid_size)
	
	spawn_point.x = floorf(spawn_point.x / grid_size) * grid_size
	spawn_point.y = floorf(spawn_point.y / grid_size) * grid_size

	var apple = apple_scene.instantiate()
	apple.position = spawn_point
	get_parent().add_child(apple)

func spawn_body(pos: Vector2) -> void:
	var body : Body = body_scene.instantiate()
	body.position = pos
	get_parent().add_child(body)
	body_added.emit(body)
