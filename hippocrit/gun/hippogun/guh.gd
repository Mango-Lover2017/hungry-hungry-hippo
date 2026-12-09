extends Node2D

const bullet = preload("res://gun/bullet/bullet.tscn")
@export var cooldown: float=50
@export var bloom: float=1
@onready var marker_2d: Marker2D = $Marker2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	rotation_degrees = wrap(rotation_degrees,0,360)
	if rotation_degrees >= 90 and rotation_degrees <= 270:
		scale.y = -1
	else: 
		scale.y = 1
	if Input.is_action_pressed("player_action_left"):
		shoot()

func shoot():
	var buhlet = bullet.instantiate()
	buhlet.global_position = marker_2d.global_position
	buhlet.rotation_degrees = buhlet.shot_dir.angle()
	BlobalData.what_is_a_sence.add_child(buhlet)
