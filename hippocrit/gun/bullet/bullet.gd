extends Node2D

@export var init_vel: float = 750
@export var decel: float = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("player_action_middel"):
		print(str("global %s" % get_global_mouse_position()))
		print(str(get_local_mouse_position()))
