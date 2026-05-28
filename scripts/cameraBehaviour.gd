extends Camera3D
var player
@export var positionOffset : Vector3
@export var xAngle: float
@export var lerpSpeed : float = 0.1
var nextPosition : Vector3

func _ready() -> void:
	player = get_node("/root/rootNode/game/player")

func _physics_process(delta: float) -> void:
	rotation.x = xAngle/PI
	if player:
		nextPosition = Vector3(
			player.position.x + positionOffset.x,
			player.position.y + positionOffset.y,
			player.position.z + positionOffset.z)

	position = position.lerp(nextPosition,lerpSpeed)
	#wposition = nextPosition
	
