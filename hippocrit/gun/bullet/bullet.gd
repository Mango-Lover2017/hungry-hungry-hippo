extends CharacterBody2D


@export var init_vel = 300.0
@export var decel = 1
@export var kill_speed: float = 1
@export var kill_speed_range: float = 1
var killspeed_vect = Vector2(kill_speed,kill_speed)
var shot_dir: Vector2
var inaccuracey: float

func _process(_delta: float) -> void:
	pass
	
func _enter_tree() -> void:
	shot_dir = Vector2(get_local_mouse_position()).normalized()
	velocity = init_vel*shot_dir

func _physics_process(delta: float) -> void:
	velocity = lerp(velocity,Vector2(0,0),decel*delta)
	move_and_slide()

func fuckyou() -> void:
	if velocity != killspeed_vect: 
		if Blobalfuncs.vector_range_checkf(velocity, killspeed_vect, kill_speed_range) == true:
			queue_free()
