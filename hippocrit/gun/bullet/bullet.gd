extends Node2D

@export var init_vel: float = 750
@export var decel: float = 1


<<<<<<< HEAD

func range_checkf(subject:float, refrence:float, rangebutgay:float) -> bool:
	if refrence+(rangebutgay*-1) <= subject and subject <= refrence+rangebutgay:
		return true
	else:
		return false


func vector_range_checkf(subject:Vector2, refrence:Vector2, rangebutgay:float) -> bool:
	if refrence.x+(rangebutgay*-1) <= subject.x and subject.x <= refrence.x+rangebutgay and refrence.y+(rangebutgay*-1) <= subject.y and subject.y <= refrence.y+rangebutgay:
		return true
	else:
		return false
		
func _unhandled_input(_event: InputEvent) -> void:
	pass

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func pleasebro() -> void:
	var shot_dir = Vector2(get_local_mouse_position()).normalized()
	var shot_dir_local = shot_dir+position
	var shot_power = shot_dir*distance
	shot_destination = position+shot_power
	position = shot_dir_local


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pleasebro()
	if vector_range_checkf(position, shot_destination, 1):
		queue_free()
		print(position)
		print("bro im shot des %s" % shot_destination)
		print("im gone brto")
	else:
		position = lerp(position,shot_destination,trav_rate*delta)
	if Input.is_action_just_pressed("player_action_middel"):
		print(position)
		print("bro im shot des %s" % shot_destination)
	
	
func _physics_process(_delta: float) -> void:
	pass
=======
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("player_action_middel"):
		print(str("global %s" % get_global_mouse_position()))
		print(str(get_local_mouse_position()))
>>>>>>> parent of fafd10f (fuck player scripting oml)
