extends CharacterBody2D

var speed := 100
signal scoreUP
signal playerDied
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(_delta):
	var inputVel = Input.get_axis("ui_left","ui_right")
	var aprestesalto = Input.get_action_strength("ui_accept")
	
	velocity.x = inputVel * speed
	
	if aprestesalto != 0 and is_on_floor():
		velocity.y =0
		velocity.y -= aprestesalto * 200 
	
	
	if !is_on_floor():
		velocity.y +=10
	move_and_slide()
	
	if velocity.x != 0:
		animated_sprite_2d.play("run")
	else:
		animated_sprite_2d.play("idle")
	
	if inputVel != 0:
		animated_sprite_2d.flip_h = inputVel <0 

func subirScore():
	$SubirSonido.play()
	emit_signal("scoreUP")

func morirse():
	$morirSonido.play()
	animated_sprite_2d.play("hurt")
	emit_signal("playerDied")

func _ready():
	pass

func _process(_delta):
	pass 

func _input(_event):
	pass 

func  _init():
	pass 
