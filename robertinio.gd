extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -500.0
@export var bosshp = 220
var chance = 0
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := 0
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func _on_dmgrbrt_area_entered(area: Area2D) -> void:
	bosshp -= 1
	area.queue_free()
	
func _ready() -> void:
	for i in 120:
			rotation += deg_to_rad(0.125)
			await get_tree().create_timer(0.01).timeout
	while(1==1):
		for i in 320:
			rotation -= deg_to_rad(0.125)
			await get_tree().create_timer(0.01).timeout
		for i in 320:
			rotation += deg_to_rad(0.125)
			await get_tree().create_timer(0.01).timeout

func _process(delta: float) -> void:
	if(bosshp<140):
		%COL1.position.y +=9999
	if(bosshp<60):
		%COL2.position.y +=9999
	if(bosshp<1):
		get_tree().change_scene_to_file("res://cutscene2.tscn")
	chance = randi_range(1,500)
	if(chance==1):
		velocity.y = JUMP_VELOCITY
