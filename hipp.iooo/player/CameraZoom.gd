extends Camera2D

@export var locked: Node2D=null
@export var speed: float=1
@export var zoom_sensitivity: float=0.1

func _process(delta: float) -> void:
	if locked != null:
		global_position = lerp(global_position,locked.global_position,speed*delta)
	if Input.is_action_just_pressed("MouseWheel"):
		zoom += Vector2(zoom_sensitivity,zoom_sensitivity)
	if Input.is_action_just_pressed("MouseWheelReverse"):
		zoom += Vector2(zoom_sensitivity,zoom_sensitivity)*-1
	zoom = clamp(zoom,Vector2(0.7,0.7),Vector2(2.1,2.1))
	limit_bottom=750
	limit_top=-750
