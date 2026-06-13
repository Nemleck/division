extends Node2D

const player_part_scene = preload("res://player_part.tscn")

@onready
var obstacles = $obstacles

var pressing_division_key = 0

const SCREEN_HEIGHT = 650
var can_divide = true
var can_point_assemble = true

var max_division = 3
var division_ident = SCREEN_HEIGHT*0.95/4.0

var colliding = []

func create_part(hierarchy, pos, goal=null):
	var new_node = self.player_part_scene.instantiate()
	
	var new_scale = 1.0 - hierarchy/5.0
	new_node.scale = Vector2(new_scale, new_scale)
	
	new_node.hierarchy = hierarchy
	new_node.goal = goal
	new_node.position.y = pos
	
	self.add_child(new_node)

func _ready() -> void:
	create_part(1, 100, 0)
	create_part(1, -100, 0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for node in self.get_children():
		for elm in node.colliding:
			self.colliding.append(elm)
		node.colliding = []
	
	if self.can_divide and Input.is_action_just_pressed("assemble"):
		var parts = self.get_children()
		var indexes = []
		if len(parts) % 2 == 0:
			for i in range(0, len(parts), 2):
				indexes.append(i)
		elif (len(parts)-1) % 2 == 0:
			var middle = (len(parts)-1)/2
			for i in range(0, middle, 2): indexes.append(i)
			for i in range(middle+1, len(parts)-1, 2): indexes.append(i)
		else:
			for part in parts:
				part.goal = 0
		
		for index in indexes:
			var part = parts[index]
			var neighbor = parts[index+1]
			if part.hierarchy > 0:
				#part.goal = self.position.y - (part.hierarchy)*self.division_ident
				part.goal = int(neighbor.position.y + part.position.y) / 2
				neighbor.goal = part.goal
	
	# Allows to press division key before it has reassembled, sort of "queue"
	if self.can_divide and Input.is_action_just_pressed("divide"):
		self.pressing_division_key = 1
	
	if self.pressing_division_key > 0:
		for part in self.get_children():
			if part.hierarchy < self.max_division:
				self.pressing_division_key = 0
				
				for i in [1,-1]:
					self.create_part(part.hierarchy + 1, part.position.y + i, part.position.y + i*division_ident)
				
				self.remove_child(part)
	else:
		self.pressing_division_key -= delta
		if self.pressing_division_key < 0:
			self.pressing_division_key = 0
	
	# Move elements
	for part in self.get_children():
		if part.goal != null:
			var click_speed = 1
			if Input.is_action_pressed("speed_key"):
				click_speed = 2
			
			var distance = part.goal - part.position.y
			var delta_distance = delta * part.speed * click_speed
			
			if abs(distance) > delta_distance:
				part.position.y += delta_distance * sign(distance)
				#print_debug(part.position.y)
			else:
				part.position.y = part.goal
				part.goal = null
		
		# Assemble two parts in the same place
		for node in self.get_children():
			if node != part:
				if part.clicked:
					part.clicked = false
					node.goal = part.position.y
				
				if node.position.y == part.position.y and node.hierarchy == part.hierarchy:
					var summed_hierarchy = part.hierarchy - 1
					
					if summed_hierarchy < 0:
						summed_hierarchy = 0
					
					var goal
					if node.goal and part.goal:
						goal = min(abs(node.goal),abs(part.goal))
					
					self.remove_child(node)
					self.remove_child(part)
					
					self.create_part(summed_hierarchy, part.position.y, goal)
					
					return
