extends Node2D

var health: int
@export var trav_rate: float = 1
var shot_destination: Vector2
@onready var hippo: CharacterBody2D = $"../hippo"

func _unhandled_input(_event: InputEvent) -> void:
	pass

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _enter_tree() -> void:
	health = 3

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(hippo.global_position-global_position)
	shot_destination = hippo.global_position
	health = clamp(health,0,3)
	if health == 0:
		queue_free()
	if Blobalfuncs.vector_range_checkf(position, shot_destination, 1):
		queue_free()
		print(position)
		print("bro im shot des %s" % shot_destination)
		print("im gone brto")
	else:
		position = lerp(position,shot_destination,trav_rate*delta)
	if Input.is_action_just_pressed("player_action_middel"):
		print(position)
		print("bro im shot des %s" % shot_destination)

func _on_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("bullets"):
		health -= 1
		print("health is %s" % health)
