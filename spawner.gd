extends Node2D

var ColeccionableEscena = preload("res://Escenas/coleccionable.tscn")

var dificultad = .4

func _ready():
	$Timer.stop()
	$Timer.wait_time = randf_range(2,4)
	$Timer.start()


func _on_timer_timeout():
	dificultad+= .03
	var coleccionable = ColeccionableEscena.instantiate()
	coleccionable.Speed += dificultad
	add_child(coleccionable)
