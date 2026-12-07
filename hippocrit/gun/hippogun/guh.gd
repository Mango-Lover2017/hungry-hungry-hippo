extends Node2D

const bullet = preload("res://gun/bullet/bullet.tscn")
@export var cooldown: float=50
@export var bloom: float=1
var rngeeg = RandomNumberGenerator.new()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	rotation_degrees = wrap(rotation_degrees,0,360)
	if rotation_degrees >= 90 and rotation_degrees <= 270:
		scale.y = -1
	else:
		scale.y = 1
	print(str(rotation_degrees))
	if Input.is_action_pressed("player_action_left"):
		var bullet_instantce = bullet.instantiate()
		var inaccuracey = rngeeg.randf_range(bloom*-1,bloom)
		get_tree().root.add_child(bullet_instantce)
		bullet_instantce.global_position = global_position
		bullet_instantce.rotation_degrees = float(rotation_degrees+inaccuracey)
		await get_tree().create_timer(cooldown*delta).timeout
	
