extends Node2D
class_name Player_Part

var goal = 100
var speed = 800
var hierarchy = 0

var colliding = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_area_2d_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if "collision_type" in area.get_meta_list():
		self.colliding.append(area.get_meta("collision_type"))

var mouse_in_area = false
var clicked = false
func _on_area_2d_mouse_entered() -> void:
	self.mouse_in_area = true

func _on_area_2d_mouse_exited() -> void:
	self.mouse_in_area = false

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if self.mouse_in_area:
		self.clicked = true
