extends Area2D

var ammo =  preload("res://ammo.tscn")
var s = true

func _process(delta: float) -> void:
	if Input.is_action_pressed("shoot") and s:
		var c = 0
		Musicbg.playammo()
		for i in 4:
			var clone = ammo.instantiate()
			clone.global_position = global_position
			clone.global_rotation = deg_to_rad(c)
			c+=90
			%lvl1.add_child(clone)
		s = false
		await get_tree().create_timer(0.25).timeout
		s = true
