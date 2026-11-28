extends CharacterBody3D

var speed = 6.0
var mouse_sens = 0.003
var hp = 100

@onready var camera = $Camera3D
@onready var ui_hp = $"../UI/HPBar"

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	add_to_group("player")
	
	var gun_scene = load("res://m4a1_sparkling_glaze__standoff_2.glb") # Загружаем оружие
	if gun_scene:
		var gun = gun_scene.instantiate()
		gun.position = Vector3(0.25, -0.2, -0.5)
		gun.rotation_degrees = Vector3(0, 180, 0)
		gun.scale = Vector3(0.5, 0.5, 0.5)
		camera.add_child(gun)

func _physics_process(delta):
	var input_dir = Vector3.ZERO
	if Input.is_key_pressed(KEY_W): input_dir.z -= 1
	if Input.is_key_pressed(KEY_S): input_dir.z += 1
	if Input.is_key_pressed(KEY_A): input_dir.x -= 1
	if Input.is_key_pressed(KEY_D): input_dir.x += 1
	
	var dir = (transform.basis * input_dir).normalized()
	velocity = dir * speed
	velocity.y -= 9.8 * delta
	move_and_slide()

func _unhandled_input(event):
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sens)
		camera.rotate_x(-event.relative.y * mouse_sens)
		camera.rotation.x = clamp(camera.rotation.x, -1.5, 1.5)
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		shoot()

func shoot():
	var space = get_world_3d().direct_space_state
	var from = camera.global_position
	var to = from + -camera.global_transform.basis.z * 100
	var query = PhysicsRayQueryParameters3D.create(from, to)
	var result = space.intersect_ray(query)
	
	if result and result.collider.has_method("take_damage"):
		result.collider.take_damage(25)
		get_tree().current_scene.add_score()

func take_damage(amount):
	hp -= amount
	ui_hp.value = hp
	if hp <= 0:
		hp = 0
		get_tree().current_scene.ui_score.text = "ВЫ ПРОИГРАЛИ"
