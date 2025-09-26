extends CharacterBody2D
var r = 45
var speed = 210
func _physics_process(delta: float) -> void:
	velocity=speed*Vector2(cos(deg_to_rad(r)),sin(deg_to_rad(r)))
	move_and_slide()


func _on_p_4_body_entered(body: Node2D) -> void:
	if(r==-135):
		r=-45
	if(r==135):
		r=45
func _on_p_3_body_entered(body: Node2D) -> void:
	if(r==45):
		r=135
	if(r==-45):
		r=-135
func _on_p_2_body_entered(body: Node2D) -> void:
	if(r==135):
		r=-135
	if(r==45):
		r=-45
func _on_p_1_body_entered(body: Node2D) -> void:
	if(r==-45):
		r=45
	if(r==-135):
		r=135

func _ready() -> void:
	while(1==1):
		var a = global_position
		await get_tree().create_timer(0.5).timeout
		if(floor(a) == floor(global_position)):
			r=-r
