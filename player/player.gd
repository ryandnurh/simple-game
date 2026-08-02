extends CharacterBody2D

const gravity = 60

const jump_impulse = 1200
const max_speed = 400 
const max_fall_speed =  800
const max_glide_speed = max_fall_speed / 3

var acceleration = 60
var friction = 80

var state = IDLE

enum {
	IDLE,
	RUN,
	JUMP,
	GLIDE,
	DEAD
}

func _physics_process(delta: float) -> void:
	adjust_velocity()
	move_and_slide()
	animate_player()

func adjust_velocity():
	var direction = Input.get_axis("move_left", "move_right")
	var target_speed = direction * max_speed
	var rate = acceleration if direction != 0 else friction
	
	velocity.x = move_toward(velocity.x, target_speed, rate)
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -jump_impulse

	if not is_on_floor():
		velocity.y += gravity
		if state == GLIDE:
			velocity.y = min(max_glide_speed, velocity.y)
		else:
			velocity.y = min(max_fall_speed, velocity.y)

func animate_player():
	match state:
		DEAD:
			$AnimatedSprite2D.play("dead")
		JUMP:
			$AnimatedSprite2D.play("jump")
		RUN:
			$AnimatedSprite2D.play("run")
		GLIDE:
			$AnimatedSprite2D.play("glide")
		IDLE:
			$AnimatedSprite2D.play("idle")
		
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
	elif velocity.x > 0:
		$AnimatedSprite2D.flip_h = false
	
	if is_zero_approx(velocity.x) and is_zero_approx(velocity.y) and is_on_floor():
		state = IDLE
	elif not is_on_floor():
		if velocity.y > 0 and Input.is_action_pressed("jump"):
			state = GLIDE
		else:
			state = JUMP
	else:
		state = RUN
