extends CharacterBody2D

var FRICTION = 150
var MAX_SPEED = 600
var SPEED = 200

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("move_right"):
		velocity.x = SPEED
	elif Input.is_action_pressed("move_left"):
		velocity.x = -SPEED
	
	move_and_slide()
	velocity = velocity.move_toward(Vector2.ZERO, FRICTION)
	
	animate_player()
	

func animate_player():
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
	else:
		$AnimatedSprite2D.flip_h = false
	
	if velocity.x == 0:
		$AnimatedSprite2D.play("idle")
	else:
		$AnimatedSprite2D.play("run")
