extends Camera2D

# Reset camera
var base_abs = self.position.x

var x = null
func activate():
	self.x = -10

func _process(delta: float) -> void:
	if self.x != null:
		self.position.x = self.base_abs + cos(x)*3
		self.x += delta * 50
		
		if self.x > 10:
			self.x = null
			self.position.x = self.base_abs
