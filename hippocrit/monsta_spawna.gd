extends Node2D

var wave_timer: float
var current_wave: int
var list_creation_running: bool = false
var mile_stone1:bool = false
var mile_stone2:bool = false
var spawn_pos: Vector2
var spawn_dis: float
@onready var spawns_allowed: Array
@onready var spawns_queued: Array 
var OpCost: Dictionary[String,int] = {
	"tri":1,
	"quad":2,
	"penta":3,
	"hexa":5,
	"octa":6
}
var enemyindex: Dictionary[int,String] = {
	0:"tri",
	1:"quad",
	2:"penta",
	3:"hexa",
	4:"octa",
}


func list_creation (triagon:bool,quadagon:bool,pentagon:bool,hexagon:bool,octagon:bool,budget:int):
	var spawns_given: Array = [triagon,quadagon,pentagon,hexagon,octagon]
	var index_counter: int = 0
	if list_creation_running == false:
		list_creation_running = true
		for i in spawns_given:
			if spawns_given[index_counter] == true:
				spawns_allowed.append(enemyindex[index_counter])
				print(str("indez %s" % index_counter))
			index_counter += 1
		while budget >= 0:
			var eny_add = spawns_allowed.pick_random()
			var eny_cost = OpCost[eny_add]
			budget -= eny_cost
			spawns_queued.append(str(eny_add))
		print(spawns_given)
		print(spawns_allowed)
		print(spawns_queued)
		print(budget)
		list_creation_running = false


func spawing_position(spawm_distance:float):
	spawn_dis = spawm_distance
	var spawn_normd_vect: Vector2 
	var spawn_ang = randf_range(0,360)
	spawn_normd_vect = Vector2.from_angle(deg_to_rad(spawn_ang))
	spawn_pos = spawn_normd_vect*spawn_dis


func spawb_enemy (type:Variant):
	var enemy = type.instantiate()
	enemy.global_position = spawn_pos
	get_tree().current_scene.add_child(enemy)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


func _enter_tree() -> void:
	list_creation(1,0,0,0,0,10)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if BlobalData.player_start == true:
		Timer.new()
	if wave_timer <= 6:
		pass
