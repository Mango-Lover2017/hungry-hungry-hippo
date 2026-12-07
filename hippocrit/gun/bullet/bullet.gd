extends CharacterBody2D


@export var init_vel = 300.0
@export var decel = 1
var shot_dir: Vector2

func _process(_delta: float) -> void:
	pass

func pleasebrodir():
	shot_dir = Vector2(get_local_mouse_position()).normalized()
	var shot_inti_vel = shot_dir * init_vel
	velocity += shot_inti_vel

func _physics_process(delta: float) -> void:
	if velocity != Vector2(0,0): 
		velocity = lerp(velocity,Vector2(0,0),decel*delta)
	move_and_slide()
