extends Node3D

var inventory : Node
var stats : Node
var isPlayerReadyToTransfer: bool
var levelGenerator : Node3D

func _ready() -> void:
	inventory = get_node("/root/rootNode/interface/inventory")
	inventory.visible = false
	stats=get_node("/root/rootNode/interface/stats")
	stats.visible = true
	levelGenerator = get_node("/root/rootNode/levelGenerator")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("inventory"):
		get_tree().paused = !get_tree().paused
		inventory.visible = !inventory.visible
		stats.visible = !stats.visible
		
	if event.is_action_pressed("action") && isPlayerReadyToTransfer:
		levelGenerator.generateLevel()
