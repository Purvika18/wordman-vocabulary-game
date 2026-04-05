extends StaticBody2D

func setup(size: Vector2, color: Color):
	
	var collision = $CollisionShape2D
	var wall_rect = $Wall
	var glow_rect = $Glow
	
	#here collision shapes are created
	var shape = RectangleShape2D.new()
	shape.size = size
	collision.shape = shape
	
	#here we setup wall visual
	wall_rect.size = size
	wall_rect.position = -size / 2
	wall_rect.color = color
	
	#here we setup the glow/power
	var glow_size = size + Vector2(8, 8)
	glow_rect.size = glow_size
	glow_rect.position = -glow_size / 2
	glow_rect.color = Color(color.r, color.g, color.b, 0.3)
