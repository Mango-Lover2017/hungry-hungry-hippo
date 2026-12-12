extends Node2D

var wave_timer: float
var current_wave: int
var list_creation_running: bool = false
var mile_stone1:bool = false
var mile_stone2:bool = false
var spawn_pos: Vector2
@onready var spawns_allowed: Array
@onready var spawns_queued: Array 
var spawns_queue_index_counter: int = 0

const tri = preload("uid://c0br5kuv368rk")

var OpCost: Dictionary[String,int] = {
	"tri":1,
	"quad":2,
	"penta":3,
	"hexa":5,
	"octa":6
}

var enemyindex: Dictionary[int,String] = {
	int(0):"tri",
	int(1):"quad",
	int(2):"penta",
	int(3):"hexa",
	int(4):"octa",
}

var GRRRIMANGRYindex: Dictionary[String,Variant] = {
	"tri":tri,
	"quad":null,
	"penta":null,
	"hexa":null,
	"octa":null,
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
	var spawn_normd_vect: Vector2 
	var spawn_ang = randf_range(0,360)
	spawn_normd_vect = Vector2.from_angle(deg_to_rad(spawn_ang))
	spawn_pos = spawn_normd_vect*spawm_distance
	print(spawn_pos)


func spawb_enemy (type:Variant):
	var enemy = type.instantiate()
	enemy.global_position = spawn_pos
	get_tree().current_scene.add_child(enemy)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


func _enter_tree() -> void:
	list_creation(1,0,0,0,0,10)
	spawing_position(250)
	spawb_enemy(GRRRIMANGRYindex[spawns_queued.get(spawns_queue_index_counter)])

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if BlobalData.player_start == true:
		Timer.new()
	if Input.is_action_just_pressed("player_action_middel"):
		for i in spawns_queued:
			spawing_position(1500)
			spawb_enemy(GRRRIMANGRYindex[spawns_queued.get(spawns_queue_index_counter)])
			var string_formated = "q in %s at i = %s"
			var straign = string_formated % [spawns_queue_index_counter,int(spawns_queued.size())]
			print(straign)
			spawns_queue_index_counter += 1
		spawns_queue_index_counter = 0
