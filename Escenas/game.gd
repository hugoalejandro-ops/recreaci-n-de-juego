extends Node

@onready var player: CharacterBody2D = $Player
var scoreJugador := 0


func _ready():
	$juegoSonido.play()
	player.connect("scoreUP",subirScore)
	player.connect("playerDied",morir)

func subirScore():
	scoreJugador+=1
	$ScoreLabel.text = str(scoreJugador)

func morir():
	$DeathScreen/HBoxContainer/FinalScore.text = str(scoreJugador)
	$DeathScreen.show()
	get_tree().paused = true 
