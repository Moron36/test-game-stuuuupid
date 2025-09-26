extends CharacterBody2D


var speed = 250
var direction = Vector2(1,0)
var a = null
func _physics_process(delta: float) -> void:
	velocity = direction * speed
	move_and_slide()

func _ready() -> void:
	await get_tree().create_timer(0.1).timeout
	while(1==1):
		a = position
		await get_tree().create_timer(0.1).timeout
		if(a==position):
			direction=Vector2(randi_range(-1,1),randi_range(-1,1))


func _on_sawarea_area_entered(area: Area2D) -> void:
	speed -= speed + 100
	await get_tree().create_timer(0.25).timeout
	speed = 250
