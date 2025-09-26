extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Musicbg.stopsongs()


func _on_video_stream_player_finished() -> void:
	Musicbg.playwin()
	get_tree().change_scene_to_file("res://lvl19.tscn")
	
