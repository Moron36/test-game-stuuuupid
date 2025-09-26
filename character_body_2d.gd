extends CharacterBody2D
@export var health = 10
@export var speed = 50
var invincible = false
var input_direction = null
@export var acc = 15
var posb = null
func get_input():
	input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed
	if(velocity and speed<400):
		speed+=acc
	if(not velocity and speed>50):
		speed=50

func _physics_process(delta):
	get_input()
	move_and_slide()

func _process(delta: float) -> void:
	Pos.e = global_position
	%plrrhp.text = str($".".health)
	if(health<1):
		Musicbg.playdie()
		get_tree().reload_current_scene()
	


func _on_bluekey_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		%locksblue.queue_free()
		%bluekey.queue_free()
		%keysfx.playing = true


func _on_greenkey_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		%locksgreen.queue_free()
		%greenkey.queue_free()
		%keysfx.playing = true


func _on_purplekey_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		%lockspurple.queue_free()
		%purplekey.queue_free()
		%keysfx.playing = true


func _on_win_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl2.tscn")


func _on_bouncybox_area_entered(area: Area2D) -> void:
		%boingsfx.play()
		speed=-speed
		await get_tree().create_timer(0.1).timeout
		speed=50


func _on_win_2_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl3.tscn")
	


func _on_spikybox_area_entered(area: Area2D) -> void:
	health-=1
	speed=-speed - 20
	%hurtsfx.play()
	await get_tree().create_timer(0.1).timeout
	speed=50
	

func _on_win_3_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl4.tscn")



func _on_tp_1_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		%portalsfx.play()
		print(%tp1.get_node("tp2sprt").position)
		position = %tp1.get_node("tp2sprt").position

func _on_win_4_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl5.tscn")


func _on_win_5_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl6.tscn")


func _on_tp_2_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		%portalsfx.play()
		position = %tp2.get_node("tp2sprt").position


func _on_tp_3_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		%portalsfx.play()
		position = %tp3.get_node("tp2sprt").position


func _on_enemyarea_area_entered(area: Area2D) -> void:
	health-=1
	speed=-speed - 20
	%hurtsfx.play()
	await get_tree().create_timer(0.1).timeout
	speed=50


func _on_tp_4_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		%portalsfx.play()
		position = %tp4.get_node("tp2sprt").position


func _on_tp_5_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		%portalsfx.play()
		position = %tp5.get_node("tp2sprt").position


func _on_tp_6_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		%portalsfx.play()
		position = %tp6.get_node("tp2sprt").position


func _on_win_6_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl7.tscn")


func _on_tp_7_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		%portalsfx.play()
		position = %tp7.get_node("tp2sprt").position


func _on_tp_8_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		%portalsfx.play()
		position = %tp8.get_node("tp2sprt").position


func _on_win_7_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl8.tscn")


func _on_win_8_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl9.tscn")


func _on_plrdetect_area_entered(area: Area2D) -> void:
	health-=1
	if(speed-450>=50):
		speed-=450
	else:
		speed=50
	%hurtsfx.play()
	area.queue_free()


func _on_win_9_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		get_tree().change_scene_to_file("res://cutscene1.tscn")


func _on_rbrtarea_area_entered(area: Area2D) -> void:
	health-=1
	speed=-speed - 20
	%hurtsfx.play()
	await get_tree().create_timer(0.1).timeout
	speed=50


func _on_win_10_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl11.tscn")


func _on_win_11_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl12.tscn")





func _on_win_12_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl13.tscn")


func _on_win_13_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl14.tscn")


func _on_plrdetect_2_area_entered(area: Area2D) -> void:
	health-=1
	speed=-speed - 20
	%hurtsfx.play()
	await get_tree().create_timer(0.1).timeout
	speed=50


func _on_win_14_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl15.tscn")


func _on_win_15_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl16.tscn")


func _on_win_16_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl17.tscn")


func _on_win_17_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl18.tscn")


func _on_win_18_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		get_tree().change_scene_to_file("res://cutscene3.tscn")


func _on_win_19_area_entered(area: Area2D) -> void:
	if area == $plrarea:
		Musicbg.playwin()
		get_tree().change_scene_to_file("res://lvl20.tscn")


func _on_win_20_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
