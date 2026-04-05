extends Area2D

signal letter_collected(letter: String, pickup_node: Area2D)

var letter: String = ""
var cooldown: bool = false
var hover_offset: float = 0.0
var base_position: Vector2
var glow_pulse: float = 0.0

@onready var label = $Label
@onready var background = $Background
@onready var glow = $Glow
@onready var inner = $Inner

func set_letter(l: String):
	letter = l
	if label:
		label.text = l

func _ready():
	base_position = position
	hover_offset = randf() * TAU
	if label and letter != "":
		label.text = letter

func _process(delta):
	hover_offset += delta * 3.0
	position.y = base_position.y + sin(hover_offset) * 3.0
	
	glow_pulse += delta * 4.0
	if glow:
		var pulse = 0.35 + sin(glow_pulse) * 0.15
		glow.modulate.a = pulse

func _on_body_entered(body):
	if body.is_in_group("player") and not cooldown:
		letter_collected.emit(letter, self)

func collect_success():
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "scale", Vector2(1.5, 1.5), 0.15)
	tween.tween_property(self, "modulate:a", 0.0, 0.15)
	tween.chain().tween_callback(queue_free)

func collect_fail():
	cooldown = true
	
	var tween = create_tween()
	if background:
		background.color = Color(0.8, 0.15, 0.15)
	if inner:
		inner.color = Color(0.6, 0.1, 0.1)
	if glow:
		glow.modulate = Color(1, 0.2, 0.2, 0.5)
	
	tween.tween_property(self, "position:x", base_position.x - 8, 0.05)
	tween.tween_property(self, "position:x", base_position.x + 8, 0.05)
	tween.tween_property(self, "position:x", base_position.x - 4, 0.05)
	tween.tween_property(self, "position:x", base_position.x, 0.05)
	
	await get_tree().create_timer(1.0).timeout
	
	if background:
		background.color = Color(0.1, 0.7, 0.3)
	if inner:
		inner.color = Color(0.15, 0.5, 0.25)
	if glow:
		glow.modulate = Color(0.2, 1, 0.4, 0.4)
	cooldown = false
