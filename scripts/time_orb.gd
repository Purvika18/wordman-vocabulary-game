extends Area2D

signal orb_collected

var hover_offset: float = 0.0
var base_position: Vector2
var glow_pulse: float = 0.0
var spin_angel: float = 0.0

@onready var inner = $Inner
@onready var outer = $Outer
@onready var glow = $Glow

func _ready():
	base_position = position
	hover_offset = randf() * TAU
	glow_pulse = randf() * TAU

func _process(delta):
	#added floating animination
	hover_offset += delta * 2.5
	position.y = base_position.y + sin(hover_offset) * 5.0
	
	#addec spining effect
	spin_angel += delta * 3.0
	if inner:
		inner.rotation = spin_angel
	
	#glow pulsing 
	glow_pulse += delta * 5.0
	if glow:
		var pulse = 0.5 + sin(glow_pulse) * 0.3
		glow.modulate.a = pulse
	#added shimmer
	if outer:
		var shimmer = 0.8 + sin(glow_pulse * 0.7) * 0.2
		outer.color = Color(1, 0.85 * shimmer, 0.2, 1)

func _on_body_entered(body):
	if body.is_in_group("player"):
		orb_collected.emit()
		#collected the animination
		var tween = create_tween()
		tween.set_parallel(true)
		tween.tween_property(self, "scale", Vector2(2.0, 2.0), 0.2)
		tween.tween_property(self, "modulate:a", 0.0, 0.2)
		tween.chain().tween_callback(queue_free)
