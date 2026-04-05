extends CharacterBody2D

const SPEED = 280.0

var mouth_angle: float = 0.0
var mouth_open: bool = true
var mouth_speed: float = 8.0
var facing_direction: float = 0.0

@onready var body = $Body
@onready var mouth = $Mouth

func _physics_process(delta):
	var direction = Vector2.ZERO
	
	if Input.is_action_pressed("move_up"):
		direction.y -= 1
		facing_direction = -PI/2
	if Input.is_action_pressed("move_down"):
		direction.y += 1
		facing_direction = PI/2
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
		facing_direction = PI
	if Input.is_action_pressed("move_right"):
		direction.x += 1
		facing_direction = 0
	
	if direction != Vector2.ZERO:
		direction = direction.normalized()
		_animate_mouth(delta)
	
	velocity = direction * SPEED
	move_and_slide()
	rotation = facing_direction

func _animate_mouth(delta):
	if mouth_open:
		mouth_angle += mouth_speed * delta
		if mouth_angle >= 0.5:
			mouth_open = false
	else:
		mouth_angle -= mouth_speed * delta
		if mouth_angle <= 0.0:
			mouth_open = true
	
	mouth_angle = clamp(mouth_angle, 0.0, 0.5)
	_update_mouth_visual()

func _update_mouth_visual():
	if mouth:
		mouth.scale.y = 0.3 + mouth_angle * 1.4
