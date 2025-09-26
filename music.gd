extends AudioStreamPlayer2D



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(playing==false):
		playing=true
