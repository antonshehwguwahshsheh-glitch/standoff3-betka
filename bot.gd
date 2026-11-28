extends CharacterBody3D

var hp = 50
var speed = 3.0
var target = null

func _ready():
	var mesh = MeshInstance3D.new()
	var cap = CapsuleMesh.new()
	mesh.mesh = cap
	var mat = StandardMaterial3D.new()
	mat.albedo_color = Color(0.8, 0.1, 0.1)
	mesh.material_override = mat
	add_child(mesh)
	
	var col = CollisionShape3D.new()
	var shape = CapsuleShape3D.new()
	col.shape = shape
	add_child(col)
	
	target = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	if not target: return
	var dir = (target.global_position - global_position).normalized()
	velocity.x = dir.x * speed
	velocity.z = dir.z * speed
	velocity.y -= 9.8 * delta
	move_and_slide()

func take_damage(amount):
	hp -= amount
	if hp <= 0:
		die()

func die():
	queue_free()
