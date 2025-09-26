extends CharacterBody2D


var speed = 300.0
var input_direction = Vector2(0,0)

func _physics_process(delta):
	input_direction = Vector2(randi_range(-1,1),randi_range(-1,1))
	velocity = (input_direction) * speed
	await get_tree().create_timer(0.25).timeout
	move_and_slide()
