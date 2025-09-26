extends Area2D
@export var speed = 250
var bullet = preload("res://bullet_1.tscn")
var c = 45
func _physics_process(delta):
	position += transform.x * speed * delta

func _on_body_entered(body):
	for i in 3:
		var a = bullet.instantiate()
		a.global_position = global_position
		a.global_rotation = global_rotation + deg_to_rad(c)
		Lvl.level.add_child(a)
		c-=45
	Musicbg.playblt()
	queue_free()
	
