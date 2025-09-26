extends Node2D

# Called when the node enters the scene tree for the first time.
func _process(delta:float) -> void:
	Lvl.level = %lvl1
	Musicbg.playmusic2()
	


func _on_plrdetect_area_entered(area: Area2D) -> void:
	pass # Replace with function body.


func _on_restart_pressed() -> void:
	Musicbg.playre()
	get_tree().reload_current_scene()
	


func _on_restart_mouse_entered() -> void:
	%RESTARTsprt.modulate = Color.DIM_GRAY

func _on_restart_mouse_exited() -> void:
	%RESTARTsprt.modulate = Color.WHITE
