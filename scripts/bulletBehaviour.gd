extends CharacterBody3D
@export var relation : Enums.bulletRelationType
@export var speed := 500
@export var damage := 1
var existenceTimer = 0
func _physics_process(delta: float) -> void:
	existenceTimer+=delta
	if delta>=5:
		queue_free()
	velocity = -basis.z * speed * delta
	move_and_slide()

func _on_collision_checker_body_entered(body: Node3D) -> void:
	if body.is_in_group("level"):
		queue_free()
		print("killthatboy")
	if relation == Enums.bulletRelationType.PLAYER:
		if body.is_in_group("enemies"):
			body.take_damage(damage)
			queue_free()
	if relation == Enums.bulletRelationType.ENEMY:
		if body.is_in_group("player"):
			body.take_damage(damage)
			queue_free()
