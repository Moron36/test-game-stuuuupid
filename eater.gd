extends CharacterBody2D


const SPEED = 250
var dir = Vector2(1,0)

func _ready() -> void:
	$eatersprt.play()
	while(1==1):
		var a = global_position
		await get_tree().create_timer(0.5).timeout
		if(a==global_position):
			dir=-dir
		await get_tree().create_timer(0.1).timeout

func _physics_process(delta: float) -> void:
	velocity = SPEED * dir
	move_and_slide()


func _on_eaterarea_body_entered(body: Node2D) -> void:
	dir = -dir
