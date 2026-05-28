extends Node3D
@export var roomAmount : int
@export var roomScenes : Array[PackedScene]
@export var exitRoomScene : PackedScene
@export var startRoomScene : PackedScene
var player
func _ready() -> void:
	player = get_node("/root/rootNode/game/player")
	generateLevel()

func generateLevel():
	for child in get_children():
		child.queue_free()
	var csgcombiner = CSGCombiner3D.new()
	csgcombiner.use_collision = true
	add_child(csgcombiner)
	var prevRoom
	for i in roomAmount:
		var instance: Node3D
		if i == 0:
			instance = startRoomScene.instantiate()
		elif i == roomAmount - 1:
			instance = exitRoomScene.instantiate()
		else:
			instance = roomScenes.pick_random().instantiate()
		csgcombiner.add_child(instance)
		if prevRoom:
			instance.global_position = prevRoom.get_node("exitPoint").global_position
		prevRoom = instance
		player.global_position = Vector3.UP
