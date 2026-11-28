extends Control

@onready var play_btn = $PlayButton

func _ready():
	play_btn.pressed.connect(_on_play_pressed)

func _on_play_pressed():
	get_tree().change_scene_to_file("res://main.tscn")
