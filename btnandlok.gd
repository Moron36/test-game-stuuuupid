extends Node
var a = 0
func _on_button_area_entered(area: Area2D) -> void:
	if(a == 0):
		$tiles.enabled = false
		$button/btnsprt.frame = 1
		%btnonsfx.play()
		a=1
func _on_button_area_exited(area: Area2D) -> void:
	if(a == 1):
		$tiles.enabled = true
		$button/btnsprt.frame = 0
		%btnoffsfx.play()
		a=0
