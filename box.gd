extends CharacterBody2D


const speed = 200
var direction = Vector2(0,0)
func _physics_process(delta: float) -> void:
	velocity = direction * speed
	move_and_slide()

func _on_boxarea_1_area_entered(area: Area2D) -> void:
	direction = Vector2(0,-1)
	await get_tree().create_timer(0.1).timeout
	direction = Vector2(0,0)


func _on_boxarea_2_area_entered(area: Area2D) -> void:
	direction = Vector2(0,1)
	await get_tree().create_timer(0.1).timeout
	direction = Vector2(0,0)


func _on_boxarea_3_area_entered(area: Area2D) -> void:
	direction = Vector2(-1,0)
	await get_tree().create_timer(0.1).timeout
	direction = Vector2(0,0)


func _on_boxarea_4_area_entered(area: Area2D) -> void:
	direction = Vector2(1,0)
	await get_tree().create_timer(0.1).timeout
	direction = Vector2(0,0)
