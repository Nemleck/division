extends Node2D

@onready
var damage_ui = $damage_UI
@onready
var camera = $Camera2D
@onready
var obstacles = $obstacles
@onready
var player = $Player
@onready
var background = $background
@onready
var score_node = $score
var score = 0
@onready
var coins_node = $score
var coins = 0

var obstacle_scene = preload("res://obstacle.tscn")
var coin_scene = preload("res://coin.tscn")

var health = 4
#const colors = [[0, 183, 243], [0, 170, 120], [209, 160, 0], [248, 72, 0]]
var game_speed = 1.5

var levelLoader = null

func update_counter(counter, value):
	counter.text = str(value)

func _ready() -> void:
	# Start game
	damage_ui.modulate.a = 0
	
	levelLoader = LevelLoader.new()
	levelLoader.setup()

func random_scale():
	return randi_range(round(100), round(180))/100.0

var time = 0
func _process(delta: float) -> void:
	time += delta
	if time >= 3/self.game_speed:
		time -= 3/self.game_speed
		self.score += 1
		update_counter(score_node, score)
		
		var new_obstacle = obstacle_scene.instantiate()
		
		new_obstacle.scale = Vector2(random_scale(), random_scale())
		new_obstacle.position.y = randi_range(0, 650)
		new_obstacle.position.x = 1200
		new_obstacle.speed *= self.game_speed
		
		obstacles.add_child(new_obstacle)
		
		var new_coin = coin_scene.instantiate()
		new_coin.position.y = randi_range(0, 650)
		new_coin.position.x = 1200
	
		obstacles.add_child(new_coin)
	
		self.game_speed += 0.02
		
	for elm in player.colliding:
		if elm == "damage":
			damage_ui.activate()
			camera.activate()
			
			self.health -= 1
			
			if score >= 2:
				self.score -= 2
			else:
				self.score = 0
			update_counter(score_node, score)
		elif elm == "coin":
			self.coins += 1
			update_counter(self.coins_node, self.coins)
		
	player.colliding = []
	
	for obstacle in self.obstacles.get_children():
		obstacle.position.x -= obstacle.speed*delta
		
		if obstacle.position.x < 0:
			obstacles.remove_child(obstacle)
