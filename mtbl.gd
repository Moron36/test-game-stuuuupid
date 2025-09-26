extends CharacterBody2D

var SPEED = 80.0
@export var bosshp = 300
var chance = 0
var dir = Vector2(0,0)
var att = 0
var bullet = preload("res://bullet_1.tscn")
var homing = preload("res://bullet_2.tscn")
var split = preload("res://bullet_3.tscn")
var eaa = true
func _physics_process(delta: float) -> void:
	velocity = dir * SPEED
	move_and_slide()



func _on_marea_2_area_entered(area: Area2D) -> void:
	area.queue_free()
	bosshp-=1
func _process(delta: float) -> void:
	if(bosshp<1):
		get_tree().change_scene_to_file("res://cutscene4.tscn")

func _ready() -> void:
	for i in 9:
		dir = Vector2(cos(get_angle_to(%Plr.global_position)),sin(get_angle_to(%Plr.global_position)))
		await get_tree().create_timer(0.1).timeout
	dir=Vector2(0,0)
	while bosshp > 100:
		if bosshp > 200:
			for i in randi_range(9,16):
				dir = Vector2(cos(get_angle_to(%Plr.global_position)),sin(get_angle_to(%Plr.global_position)))
				await get_tree().create_timer(0.1).timeout
		else:
			if eaa:
				%eater.global_position = global_position
				%eater2.global_position = global_position + Vector2(0,-10)
				eaa=false
			for i in randi_range(8,14):
				dir = Vector2(cos(get_angle_to(%Plr.global_position)),sin(get_angle_to(%Plr.global_position)))
				await get_tree().create_timer(0.1).timeout
		dir=Vector2(0,0)
		att=randi_range(1,7)
		rotation = 0
		if att<4:
			$msprt.frame=1
			await get_tree().create_timer(0.4).timeout
			%msfx3.play()
			var c = deg_to_rad(0)
			for i in 8:
				var clone = bullet.instantiate()
				clone.global_position = $msprt.global_position
				clone.rotation = global_rotation + c
			
				%lvl1.add_child(clone)
				c+= deg_to_rad(45)
			SPEED = 500
			$msprt.frame=2
			dir = Vector2(cos(get_angle_to(%Plr.global_position)),sin(get_angle_to(%Plr.global_position)))
			await get_tree().create_timer(0.4).timeout
			c = deg_to_rad(60)
			for i in 8:
			
				var clone = bullet.instantiate()
				clone.global_position = $msprt.global_position
				clone.rotation = global_rotation + c
				
				%lvl1.add_child(clone)
				c+= deg_to_rad(45)
			await get_tree().create_timer(0.1).timeout
			%msfx3.play()
			await get_tree().create_timer(0.25).timeout
			c = deg_to_rad(0)
			for i in 8:
			
				var clone = bullet.instantiate()
				clone.global_position = $msprt.global_position
				clone.rotation = global_rotation + c
				
				%lvl1.add_child(clone)
				c+= deg_to_rad(45)
			await get_tree().create_timer(0.1).timeout
			%msfx3.play()
			SPEED = 80
			dir = Vector2(0,0)
			$msprt.frame=4
			await get_tree().create_timer(0.4).timeout
			$msprt.frame=0
		if att>=4 and att<6:
			$msprt.frame=1
			await get_tree().create_timer(0.15).timeout
			%msfx1.play()
			$msprt.frame = 3
			var c=get_angle_to(%Plr.global_position)
			var d=get_angle_to(%Plr.global_position)
			for i in randi_range(4,6):
				var clone = bullet.instantiate()
				clone.global_position = $msprt.global_position
				clone.rotation = global_rotation + deg_to_rad(c) + d + deg_to_rad(180)
				print(clone.global_position)
				%lvl1.add_child(clone)
				c=randi_range(90,-90)
			await get_tree().create_timer(0.1).timeout
			for i in randi_range(4,6):
				var clone = bullet.instantiate()
				clone.global_position = $msprt.global_position
				clone.rotation = global_rotation + deg_to_rad(c) + d + deg_to_rad(180)
				print(clone.global_position)
				%lvl1.add_child(clone)
				c=randi_range(90,-90)
			await get_tree().create_timer(0.1).timeout
			for i in randi_range(4,6):
				var clone = bullet.instantiate()
				clone.global_position = $msprt.global_position
				clone.rotation = global_rotation + deg_to_rad(c) + d + deg_to_rad(180)
				print(clone.global_position)
				%lvl1.add_child(clone)
				c=randi_range(90,-90)
			await get_tree().create_timer(0.1).timeout
			for i in randi_range(4,6):
				var clone = bullet.instantiate()
				clone.global_position = $msprt.global_position
				clone.rotation = global_rotation + deg_to_rad(c) + d + deg_to_rad(180)
				print(clone.global_position)
				%lvl1.add_child(clone)
				c=randi_range(90,-90)
			await get_tree().create_timer(0.1).timeout
			for i in randi_range(4,6):
				var clone = bullet.instantiate()
				clone.global_position = $msprt.global_position
				clone.rotation = global_rotation + deg_to_rad(c) + d + deg_to_rad(180)
				print(clone.global_position)
				%lvl1.add_child(clone)
				c=randi_range(90,-90)
			await get_tree().create_timer(0.1).timeout
			$msprt.frame=0
			await get_tree().create_timer(0.25).timeout
		if att==6:
			dir = Vector2(0,0)
			$msprt.frame=1
			await get_tree().create_timer(0.2).timeout
			%msfx2.play()
			$msprt.frame = 2
			var clone = homing.instantiate()
			clone.global_position = global_position
			clone.rotation = global_rotation 
			%lvl1.add_child(clone)
			await get_tree().create_timer(0.25).timeout
			$msprt.frame=0
		if att==7:
			$msprt.frame=1
			await get_tree().create_timer(0.2).timeout
			%msfx1.play()
			$msprt.frame = 3
			var c= 0
			var d=get_angle_to(%Plr.global_position)
			for i in 3:
				var clone = split.instantiate()
				clone.global_position = $msprt.global_position
				clone.global_rotation = global_rotation + d + c
				if c>=0:
					c=-45
				else:
					c=45
				%lvl1.add_child(clone)
			await get_tree().create_timer(0.1).timeout
			$msprt.frame=0
			await get_tree().create_timer(0.1).timeout
	SPEED = 500
	for i in 12:
		dir = Vector2(cos(get_angle_to(Vector2(0,0))),sin(get_angle_to(Vector2(0,0))))
		if(global_position == Vector2(0,0)):
			SPEED = 0
		await get_tree().create_timer(0.1).timeout
		SPEED*=9/8
	global_position = Vector2(0,0)
	SPEED=0
	var c = 90
	$msprt.frame=4
	for i in 8:
		var clone = bullet.instantiate()
		clone.global_position = global_position
		clone.global_rotation = deg_to_rad(c)
		c+=180
		%lvl1.add_child(clone)
		%msfx3.play()
		await get_tree().create_timer(0.1).timeout
	await get_tree().create_timer(0.2).timeout
	$"cont2/laser".enabled = true
	$cont2/laser2.enabled = true
	%msfx2.play()
	_start_phase_2()
	$msprt.frame=2
	while(1==1):
		global_position = Vector2(0,0)
		if($msprt.frame==2):
			$msprt.frame=4
		else:
			$msprt.frame=2
		await get_tree().create_timer(0.1).timeout
		$"cont2/laser".global_rotation += deg_to_rad(1)
		$"cont2/laser2".global_rotation += deg_to_rad(1)
		$"cont2/lasar".global_rotation = $"cont2/laser".global_rotation
		$"cont2/lasar2".global_rotation = $"cont2/laser".global_rotation
		$"cont2/lasar3".global_rotation = $"cont2/laser".global_rotation
		
func _on_marea_area_entered(area: Area2D) -> void:
	if area==%plrdetect2:
		dir=-dir
		await get_tree().create_timer(0.25).timeout
		dir=-dir

func _start_phase_2() -> void:
	await get_tree().create_timer(0.5).timeout
	var att=0
	while(bosshp>0):
		att=randi_range(1,5)
		await get_tree().create_timer(0.75).timeout
		if(att<=2):
			%msfx4.play()
			var c = randi_range(0,360)
			for i in 4:
				for j in 10:
					var clone = bullet.instantiate()
					clone.global_position = global_position
					clone.rotation = deg_to_rad(c)
					%lvl1.add_child(clone)
					c+=36
				await get_tree().create_timer(1).timeout
				c = randi_range(0,360)
				for j in 8:
					var clone = bullet.instantiate()
					clone.global_position = global_position
					clone.rotation = deg_to_rad(c)
					%lvl1.add_child(clone)
					c+=45
				await get_tree().create_timer(1).timeout
				if(bosshp<1):
					get_tree().change_scene_to_file("res://cutscene4.tscn")
			await get_tree().create_timer(0.5).timeout
		if(att>2 && att<5):
			%msfx4.play()
			var c = randi_range(0,360)
			for i in 3:
				for j in 3:
					var clone = split.instantiate()
					clone.global_position = global_position
					clone.rotation = deg_to_rad(c)
					%lvl1.add_child(clone)
					c+=120
				await get_tree().create_timer(1.3).timeout
				for j in 3:
					var clone = split.instantiate()
					clone.global_position = global_position
					clone.rotation = deg_to_rad(c) + deg_to_rad(45)
					%lvl1.add_child(clone)
					c+=120
				await get_tree().create_timer(1.3).timeout
				if(bosshp<1):
					get_tree().change_scene_to_file("res://cutscene4.tscn")
		if(att==5):
			%msfx2.play()
			var clone=homing.instantiate()
			clone.global_position = global_position
			clone.rotation = deg_to_rad(90)
			%lvl1.add_child(clone)
			await get_tree().create_timer(0.5).timeout
