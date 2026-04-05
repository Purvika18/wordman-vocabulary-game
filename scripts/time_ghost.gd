extends Area2D

signal player_hit

var patrol_path: Array = []
var current_target_index: int = 0
var speed: float = 120.0
var active: bool = true
var hit_cooldown: bool = false

var hover_offset: float = 0.0
var base_y: float = 0.0

@onready var body = $Body
@onready var glow = $Glow
@onready var eyes = $Eyes

func set_path(path: Array):
	patrol_path = path
	if patrol_path.size() > 0:
		position = patrol_path[0]
		base_y = position.y
		current_target_index = 1 if patrol_path.size() > 1 else 0

func set_speed(new_speed: float):
	speed = new_speed

func _ready():
	hover_offset = randf() * TAU

func _process(delta):
	if not active or patrol_path.size() < 2:
		return
	
	#it moves towards the current target
	var target = patrol_path[current_target_index]
	var direction = (target - position).normalized()
	position += direction * speed * delta
	#floating animination here
	hover_offset += delta * 4.0
	position.y = position.y + sin(hover_offset) * 0.5
	

	if glow:
		glow.modulate.a = 0.4 + sin(hover_offset * 1.5) * 0.2
	
	#check whetehr reached the target 
	if position.distance_to(target) < 10:
		current_target_index = (current_target_index + 1) % patrol_path.size()

func _on_body_entered(body_node):
	if body_node.is_in_group("player") and not hit_cooldown:
		hit_cooldown = true
		player_hit.emit()
		
		#flash effects
		var tween = create_tween()
		modulate = Color(1, 0.3, 0.3)
		tween.tween_property(self, "modulate", Color(1, 1, 1), 0.3)
		
		await get_tree().create_timer(1.5).timeout
		hit_cooldown = false

func stop():
	active = false
