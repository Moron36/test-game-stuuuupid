extends StaticBody2D
var bullet =   preload("res://bullet_1.tscn")
func _ready() -> void:
	while(1==1):
		$trtsprt.play()
		await get_tree().create_timer(0.3).timeout
		%turretsfx.play()
		var clone = bullet.instantiate()
		clone.transform = $trtsprt.transform
		add_child(clone)
		await get_tree().create_timer(1.25).timeout
