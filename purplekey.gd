extends Area2D


func _on_plrarea_area_entered(area: Area2D) -> void:
	%lockspurple.queue_free()
	queue_free()
