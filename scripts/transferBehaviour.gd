extends StaticBody3D
@onready var gameManager: Node3D

func _ready() -> void:
	gameManager = get_node("/root/rootNode/gameManager")

func _on_area_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		print("entered")
		gameManager.isPlayerReadyToTransfer = true


func _on_area_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		print("exited")
		gameManager.isPlayerReadyToTransfer = false
