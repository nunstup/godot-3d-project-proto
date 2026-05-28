extends Resource
class_name WeaponData

@export var name : String
@export var icon : Texture2D
@export var mesh : Mesh
@export var bulletScene : PackedScene
@export var shootingDelay : float = 0.2
@export var bulletSpeed : float = 500
@export var bulletDamage := 1
