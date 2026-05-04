extends Area2D


var esManzana = false
var spriteDeEnemigo = preload("res://Assets/spike.png")

var Speed := .3

func _ready():
	if randf() > .5:
		esManzana = true
	if !esManzana:
		$Sprite.texture = spriteDeEnemigo


func _on_body_entered(body):
	if body.is_in_group("Player"):
		if esManzana:
			body.subirScore()
			
		else:
			body.morirse()
		queue_free()


func _process(delta):
	position.y += Speed 
