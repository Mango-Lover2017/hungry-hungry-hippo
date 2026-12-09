extends CharacterBody2D


@export var init_vel = 300.0
@export var decel = 1
@export var kill_speed: float = 0
@export var kill_speed_range: float = 1
@export var bloom: float = 1
var killspeed_vect = Vector2(kill_speed,kill_speed)
var shot_dir: Vector2
var inaccuracey: float

func _process(_delta: float) -> void:
	fuckyou()
	
func _enter_tree() -> void:
	var launch_anlge: float
	shot_dir = Vector2(get_local_mouse_position()).normalized()
	inaccuracey = randf_range(bloom*-1,bloom)
	launch_anlge = rad_to_deg(shot_dir.angle())+inaccuracey
	velocity = init_vel*Vector2.from_angle(deg_to_rad(launch_anlge))

func _physics_process(delta: float) -> void:
	velocity = lerp(velocity,Vector2(0,0),decel*delta)
	move_and_slide()
	fuckyou()

func fuckyou() -> void:
	if velocity != killspeed_vect: 
		if Blobalfuncs.vector_range_checkf(velocity, killspeed_vect, kill_speed_range) == true:
			queue_free()
