extends CharacterBody3D

#Managers---
var gameManager: Node3D
var levelGenerator: Node3D
var inventoryManager: Node
var statsPanel : Node
#---

@export var initialHp := 5
var currentHp
@export var movementSpeed: = 5
@export var acceleration: = 5
@export var gravity := 9
@export var jumpStrenght := 10
@export var maxFallSpeed:= 25

@export_group("Shooting")
@export var weapon : WeaponData
@export var muzzle : Node3D
var shootingTimer: = 0.0

var rawInput
var movementDir
func _ready() -> void:
	gameManager = get_node("/root/rootNode/gameManager")
	levelGenerator = get_node("/root/rootNode/levelGenerator")
	inventoryManager = get_node("/root/rootNode/interface/inventory")
	statsPanel = get_node("/root/rootNode/interface/stats")
	currentHp = initialHp
	
	refresh_stats()
	
func _physics_process(delta: float) -> void:
	shooting(delta)
	rotation_to_mouse()
	movement(delta)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		velocity.y = jumpStrenght
	
func rotation_to_mouse():
	var camera = get_viewport().get_camera_3d()
	var mousePos = get_viewport().get_mouse_position()
	var rayOrigin = camera.project_ray_origin(mousePos)
	var rayDir = camera.project_ray_normal(mousePos)
	var plane = Plane(Vector3.UP, position)
	var intersection = plane.intersects_ray(rayOrigin,rayDir)
	if intersection:
		var targetPos = intersection
		look_at(targetPos,Vector3.UP)

func movement(delta):
	rawInput = Input.get_vector("move_left", "move_right","move_up", 
	"move_down")
	movementDir = Vector3(rawInput.x,0,rawInput.y)
	var targetVelocity = movementDir * movementSpeed
	velocity.x = move_toward(velocity.x, targetVelocity.x, acceleration*delta)
	velocity.z = move_toward(velocity.z, targetVelocity.z, acceleration*delta)
	velocity.y -= gravity * delta
	if velocity.y < -maxFallSpeed:
		velocity.y = -maxFallSpeed
	move_and_slide()
	
func shooting(delta):
	shootingTimer+=delta
	if shootingTimer>weapon.shootingDelay and Input.is_action_pressed("lmb"):
		var bullet = weapon.bulletScene.instantiate()
		bullet.position = muzzle.global_position
		bullet.rotation = rotation
		get_tree().root.add_child(bullet)
		bullet.relation = Enums.bulletRelationType.PLAYER
		bullet.speed = weapon.bulletSpeed
		bullet.damage = weapon.bulletDamage
		shootingTimer=0

func take_damage(damageRecieved):
	currentHp -= damageRecieved
	refresh_stats()
	if currentHp<=0:
		queue_free()

func refresh_stats():
	var heartContainer = statsPanel.get_node("heartContainer")
	if currentHp>0:
		heartContainer.columns = currentHp
	else:
		heartContainer.visible = false
		print("hide hearts")
