extends AnimatedSprite2D
var bullet = preload("res://bullet_1.tscn")
var att = 0
func _ready() -> void:
	for i in 5:
			frame = 0
			await get_tree().create_timer(0.1).timeout
			frame = 1
			await get_tree().create_timer(0.1).timeout
	while(1==1):
		for i in randi_range(5,7):
			frame = 0
			await get_tree().create_timer(0.1).timeout
			frame = 1
			await get_tree().create_timer(0.1).timeout
		att = randi_range(0,6)
		if(att<2 or att==4):
			frame = 2
			await get_tree().create_timer(0.1).timeout
			%spidersfx.play()
			frame = 3
			var clone = bullet.instantiate()
			clone.position = global_position
			clone.rotation = deg_to_rad(180)+global_rotation - deg_to_rad(90)
			%lvl1.add_child(clone)
			var clone2 = bullet.instantiate()
			clone2.position = global_position
			clone2.rotation = global_rotation - deg_to_rad(90)
			%lvl1.add_child(clone2)
			var clone3 = bullet.instantiate()
			clone3.position = global_position
			clone3.rotation = global_rotation - deg_to_rad(60)
			%lvl1.add_child(clone3)
			var clone4 = bullet.instantiate()
			clone4.position = global_position
			clone4.rotation = deg_to_rad(180)+global_rotation - deg_to_rad(60)
			%lvl1.add_child(clone4)
			var clone5 = bullet.instantiate()
			clone5.position = global_position
			clone5.rotation = global_rotation
			%lvl1.add_child(clone5)
			var clone6 = bullet.instantiate()
			clone6.position = global_position
			clone6.rotation = global_rotation + deg_to_rad(180)
			%lvl1.add_child(clone6)
			var clone7 = bullet.instantiate()
			clone7.position = global_position
			clone7.rotation = deg_to_rad(180)+global_rotation - deg_to_rad(30)
			%lvl1.add_child(clone7)
			var clone8 = bullet.instantiate()
			clone8.position = global_position
			clone8.rotation = global_rotation - deg_to_rad(30)
			%lvl1.add_child(clone8)
			var clone9 = bullet.instantiate()
			clone9.position = global_position
			clone9.rotation = deg_to_rad(180)+global_rotation - deg_to_rad(150)
			%lvl1.add_child(clone9)
			var clone10 = bullet.instantiate()
			clone10.position = global_position
			clone10.rotation = global_rotation - deg_to_rad(150)
			%lvl1.add_child(clone10)
			var clone11 = bullet.instantiate()
			clone11.position = global_position
			clone11.rotation = global_rotation - deg_to_rad(120)
			%lvl1.add_child(clone11)
			var clone12 = bullet.instantiate()
			clone12.position = global_position
			clone12.rotation = deg_to_rad(180)+global_rotation - deg_to_rad(120)
			%lvl1.add_child(clone12)
			await get_tree().create_timer(0.1).timeout
		if(att==2):
			
			frame=2
			await get_tree().create_timer(0.5).timeout
			frame=3
			for i in randi_range(15,30):
				%spidersfx.play()
				var clone = bullet.instantiate()
				clone.position = global_position
				clone.rotation = get_angle_to(%Plr.position) + deg_to_rad(180) + deg_to_rad(randi_range(-10,10))
				%lvl1.add_child(clone)
				await get_tree().create_timer(0.1).timeout
			await get_tree().create_timer(0.1).timeout
		if(att>2 && att<4):
			frame = 2
			await get_tree().create_timer(0.1).timeout
			%spidersfx.play()
			frame = 3
			var clone = bullet.instantiate()
			clone.position = global_position
			clone.rotation = get_angle_to(%Plr.position) + deg_to_rad(180)
			%lvl1.add_child(clone)
			var clone2 = bullet.instantiate()
			clone2.position = global_position
			clone2.rotation = get_angle_to(%Plr.position) + deg_to_rad(225)
			%lvl1.add_child(clone2)
			var clone3 = bullet.instantiate()
			clone3.position = global_position
			clone3.rotation = get_angle_to(%Plr.position) + deg_to_rad(135)
			%lvl1.add_child(clone3)
			await get_tree().create_timer(0.25).timeout
			%spidersfx.play()
			var clone4 = bullet.instantiate()
			clone4.position = global_position
			clone4.rotation = get_angle_to(%Plr.position) + deg_to_rad(180) + deg_to_rad(randi_range(-45,45))
			%lvl1.add_child(clone4)
			var clone5 = bullet.instantiate()
			clone5.position = global_position
			clone5.rotation = get_angle_to(%Plr.position) + deg_to_rad(180) + deg_to_rad(randi_range(-45,45))
			%lvl1.add_child(clone5)
			await get_tree().create_timer(0.075).timeout
		if(att>4):
			frame = 2
			await get_tree().create_timer(0.3).timeout
			frame=3
			%spidersfx.play()
			var clone = bullet.instantiate()
			clone.position = global_position
			clone.rotation = get_angle_to(%Plr.position) + deg_to_rad(195)
			%lvl1.add_child(clone)
			var clone2 = bullet.instantiate()
			clone2.position = global_position
			clone2.rotation = get_angle_to(%Plr.position) + deg_to_rad(175)
			%lvl1.add_child(clone2)
			await get_tree().create_timer(0.15).timeout
			%spidersfx.play()
			var clone3 = bullet.instantiate()
			clone3.position = global_position
			clone3.rotation = get_angle_to(%Plr.position) + deg_to_rad(225)
			%lvl1.add_child(clone3)
			var clone4 = bullet.instantiate()
			clone4.position = global_position
			clone4.rotation = get_angle_to(%Plr.position) + deg_to_rad(135)
			%lvl1.add_child(clone4)
			await get_tree().create_timer(0.15).timeout
			%spidersfx.play()
			var clone5 = bullet.instantiate()
			clone5.position = global_position
			clone5.rotation = get_angle_to(%Plr.position) + deg_to_rad(270)
			%lvl1.add_child(clone5)
			var clone6 = bullet.instantiate()
			clone6.position = global_position
			clone6.rotation = get_angle_to(%Plr.position) + deg_to_rad(90)
			%lvl1.add_child(clone6)
			await get_tree().create_timer(0.15).timeout
			%spidersfx.play()
			var clone7 = bullet.instantiate()
			clone7.position = global_position
			clone7.rotation = get_angle_to(%Plr.position) + deg_to_rad(225)
			%lvl1.add_child(clone7)
			var clone8 = bullet.instantiate()
			clone8.position = global_position
			clone8.rotation = get_angle_to(%Plr.position) + deg_to_rad(135)
			%lvl1.add_child(clone8)
			await get_tree().create_timer(0.15).timeout
			%spidersfx.play()
			var clone9 = bullet.instantiate()
			clone9.position = global_position
			clone9.rotation = get_angle_to(%Plr.position) + deg_to_rad(195)
			%lvl1.add_child(clone9)
			var clone10 = bullet.instantiate()
			clone10.position = global_position
			clone10.rotation = get_angle_to(%Plr.position) + deg_to_rad(175)
			%lvl1.add_child(clone10)
