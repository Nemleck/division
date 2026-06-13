extends Node2D

var speed = 200


func _on_area_2d_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	Callable(deferred_check).call_deferred()
	queue_free()

func deferred_check():
	if self.get_parent() != null:
		self.get_parent().remove_child(self)
