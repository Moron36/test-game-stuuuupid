extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"laser".collide_with_areas = true
	$"laser".collide_with_bodies = true
	$"laser2".collide_with_areas = true
	$"laser2".collide_with_bodies = true
	while(1==1):
		if $"laser".is_colliding() and $"laser2".is_colliding():
			$laserline.add_point($laser2.get_collision_point())
			$laserline.add_point($laser.get_collision_point())
			$laserline2.add_point($laser2.get_collision_point())
			$laserline2.add_point($laser.get_collision_point())
			$lasar.global_position = ($laser.get_collision_point() + $laser2.get_collision_point()) / 2
			$lasar.global_scale.y = ($laser.get_collision_point().y - $laser2.get_collision_point().y) / 3.5
			$lasar2.global_position = $laser.get_collision_point()
			$lasar3.global_position = $laser2.get_collision_point()
		await get_tree().create_timer(0.04).timeout
		$lasar.global_scale.y = 0
		await get_tree().create_timer(0.01).timeout
		$laserline.clear_points()
		$laserline2.clear_points()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
