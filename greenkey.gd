extends Area2D


# Called when the node enters the scene tree for the first time.





func _on_plrarea_area_entered(area: Area2D) -> void:
	%locksgreen.queue_free()
	queue_free()
