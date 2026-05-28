extends CharacterBody3D

@export var debugMode: bool
@export var enemyData: EnemyData
var currentHp : int
var shootingTimer:= 0.0
var muzzle

var player

func _ready() -> void:
	reparent.call_deferred(get_node("/root/rootNode"))
	player = get_node("/root/rootNode/game/player")
	global_rotation = Vector3.ZERO
	muzzle = get_node("MeshInstance3D2/muzzle")
	currentHp = enemyData.initialHp

func _physics_process(delta: float) -> void:
	shooting(delta)
	
func shooting(delta):
	if debugMode:
		DebugDraw3D.draw_sphere(position,enemyData.activationRange)
	shootingTimer+= delta
	var targetPos
	var distanceToTarget
	if player:
		targetPos = player.global_position
		targetPos.y = position.y
		look_at(targetPos,Vector3.UP)
		distanceToTarget = position.distance_to(targetPos)
		if (shootingTimer > enemyData.shootingDelay &&
		distanceToTarget<=enemyData.activationRange):
			var bullet = enemyData.bulletScene.instantiate()
			get_tree().root.add_child(bullet)
			bullet.relation = Enums.bulletRelationType.ENEMY
			bullet.speed = enemyData.bulletSpeed
			bullet.rotation = rotation
			bullet.global_position = muzzle.global_position
			bullet.damage = enemyData.bulletDamage
			shootingTimer=0

func take_damage(damageRecieved):
	currentHp-=damageRecieved
	if currentHp <= 0:
		queue_free()
