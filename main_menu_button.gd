extends Button

const Info_UI = preload("res://info_UI.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	var help_UI = Info_UI.instantiate()
	
	self.add_child(help_UI)
