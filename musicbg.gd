extends Node

func playmusic():
	if($bg1.playing == false):
		stopsongs()
		$bg1.play()

func playwin():
	$win.play()

func playdie():
	$die.play()

func playblt():
	$bltsfx.play()

func playre():
	$resfx.play()

func stopsongs():
	$bg1.stop()
	$bg2.stop()
	$bg3.stop()
	$bg4.stop()
func playammo():
	$ammsfx.play()

func playmusic2():
	if($bg2.playing == false):
		stopsongs()
		$bg2.play()

func playmusic3():
	if($bg3.playing == false):
		stopsongs()
		$bg3.play()

func playmusic4():
	if($bg4.playing==false):
		stopsongs()
		$bg4.play()
