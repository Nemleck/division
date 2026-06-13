extends ColorRect

var x = null
func activate():
	self.x = 0

func _process(delta: float) -> void:
	if self.x != null:
		self.modulate.a = ( 100-abs(self.x) ) / 100.0
		self.x += delta * 1000
		
		if self.x > 100:
			self.x = null
			self.modulate.a = 0
