extends Node3D

var score = 0
var max_kills = 20

@onready var player = $Player
@onready var spawn_timer = $SpawnTimer
@onready var ui_score = $UI/ScoreLabel

func _ready():
	setup_environment()
	load_map("res://dune.glb") # Загружаем карту
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	spawn_timer.start()

func setup_environment():
	var env = WorldEnvironment.new()
	var e = Environment.new()
	e.background_mode = Environment.BG_COLOR
	e.background_color = Color(0.4, 0.5, 0.8)
	e.fog_enabled = true
	e.fog_light_color = Color(0.8, 0.7, 0.5)
	e.fog_density = 0.01
	env.environment = e
	add_child(env)
	
	var light = DirectionalLight3D.new()
	light.rotation_degrees = Vector3(-45, -30, 0)
	light.light_color = Color(1.0, 0.9, 0.8)
	light.shadow_enabled = true
	add_child(light)

func load_map(map_path):
	var map_scene = load(map_path)
	if map_scene:
		var map_instance = map_scene.instantiate()
		add_child(map_instance)

func _on_spawn_timer_timeout():
	var bot = CharacterBody3D.new()
	bot.set_script(load("res://bot.gd"))
	bot.position = Vector3(randf_range(-10, 10), 2, randf_range(-10, 10))
	add_child(bot)

func add_score():
	score += 1
	ui_score.text = "Счёт: %d / %d" % [score, max_kills]
	if score >= max_kills:
		spawn_timer.stop()
		ui_score.text = "ПОБЕДА!"
