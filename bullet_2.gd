extends Area2D
@export var speed = 20
@export var angle = Vector2(0,0)
var bullet = preload("res://bullet_1.tscn")
var w = 0
func _physics_process(delta):
	position += transform.x * speed * delta
	

func _on_body_entered(body):
	Musicbg.playblt()
	queue_free()
	
func _ready() -> void:
	_start()
	while(1==1):
		var c = get_angle_to(Pos.e)
		global_rotation += c/4
		await get_tree().create_timer(0.1).timeout
		speed +=10
		

func _start() -> void:
	await get_tree().create_timer(15).timeout
	queue_free()
	
