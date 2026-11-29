tool
extends Node2D
# tool to make it run in editor

export var spd = 1.0
onready var top = get_node_or_null("radar1_top")
# Called when the node enters the scene tree for the first time.
func _ready():
	spd += rand_range( -0.5 , 0.5)
	pass 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	if top != null:
		top.rotate( spd * delta)

