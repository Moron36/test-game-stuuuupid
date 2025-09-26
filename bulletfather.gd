extends Node

func shoot(c):
	var b = $bullet1.duplicate()
	add_child(b)
	b.transform = c.transform
