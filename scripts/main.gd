extends Node2D


#level 1
var level_1_words = [
	"c1", "n11", "f5", "b7", "b8", "j1", "j4", "j5", "j6", "j7",  
	"t7", "a7", "n1", "n2", "n3", "n4", "n8", "n9", "c9", "c8",   
	"f1", "f7", "f8", "o7", "b5", "b6", "t4", "t9", "p5", "o9",   
	"d1", "k7", "c10", "a11", "p11", "p12", "f15", "d7", "f11", "f12"  
]

#level 2 
var level_2_words = [
	"o2", "o1", "o6", "a1", "b1", "b2", "b3", "b9", "b10", "f3", 
	"o10", "t8", "t6", "n10", "n0", "p1", "p2", "p3", "p4", "a4",  
	"a5", "c4", "t1", "t5", "j8", "j9", "j2", "j3", "j10", "f4",  
	"b11", "b12", "a12", "a14", "t13", "l3", "o11", "o15", "k6", "k9"  
]

#level 3
var level_3_words = [
	"a2", "a3", "a6", "a9", "o4", "o8", "o3", "o5", "f6", "f2",   
	"b4", "t3", "t2", "t10", "n5", "n6", "c3", "c5", "c7", "a8",  
	"f9", "a10", "t11", "t14", "l2", "l1", "l7", "d2", "d10", "o14", 
	"k1", "k2", "k3", "k4", "k5", "f13", "f16", "o16", "a13", "a15"   
]

# Level 4
var level_4_words = [
	"n7", "c6", "f14", "f10", "p6", "p7", "p8", "l4", "l5", "l6",  
	"o18", "f17", "f18", "f19", "f20", "t15", "b13", "p10", "l10", "d8", 
	"l9", "o12", "k8", "t12", "d3", "d4", "d5", "d6", "p13", "p14",
	"j11", "j13", "j14", "j15", "n12", "d9", "j12", "p15", "l8", "o17"  
]

# Level 5
var level_5_words = [
	"p9", "o13", "o19", "o20", "b14", "b15", "k10", 
	"n7", "c6", "f14", "o18", "f17", "t15", "l8",   
	"o17", "j11", "j12", "j13", "p15", "d9", "f18"   
]

#  settings 
var level_settings = {
	1: {"time": 35, "decoys": 2, "ghosts": 1, "ghost_speed": 100, "orbs": 2, "words": level_1_words, "color": Color(0.1, 0.5, 0.9)},
	2: {"time": 35, "decoys": 3, "ghosts": 2, "ghost_speed": 110, "orbs": 2, "words": level_2_words, "color": Color(0.2, 0.7, 0.4)},
	3: {"time": 35, "decoys": 3, "ghosts": 3, "ghost_speed": 120, "orbs": 2, "words": level_3_words, "color": Color(0.9, 0.7, 0.1)},
	4: {"time": 35, "decoys": 4, "ghosts": 4, "ghost_speed": 130, "orbs": 2, "words": level_4_words, "color": Color(0.9, 0.5, 0.1)},
	5: {"time": 35, "decoys": 4, "ghosts": 4, "ghost_speed": 140, "orbs": 2, "words": level_5_words, "color": Color(0.9, 0.2, 0.2)}
}

# Game state
var current_level: int = 1
var words_in_level: int = 0
var words_per_level: int = 3

var current_question_key: String = ""
var current_answer: String = ""
var collected_letters: String = ""
var next_letter_index: int = 0
var score: int = 0
var high_score: int = 0
var time_remaininng: float = 35.0
var max_time: float = 35.0
var game_active: bool = false
var game_over: bool = false
var game_started: bool = false
var words_completed: int = 0
var total_errors: int = 0
var combo: int = 0
var best_combo: int = 0
var round_number: int = 1
var current_maze_index: int = 0

var screen_shake: float = 0.0


var maze_layouts = [
	
	[
		[Vector2(320, 200), Vector2(120, 14), true],
		[Vector2(960, 200), Vector2(120, 14), true],
		[Vector2(400, 300), Vector2(14, 100), false],
		[Vector2(880, 300), Vector2(14, 100), false],
		[Vector2(400, 480), Vector2(14, 100), false],
		[Vector2(880, 480), Vector2(14, 100), false],
		[Vector2(320, 520), Vector2(120, 14), true],
		[Vector2(960, 520), Vector2(120, 14), true],
	],
	
	[
		[Vector2(350, 250), Vector2(14, 180), false],
		[Vector2(930, 250), Vector2(14, 180), false],
		[Vector2(350, 470), Vector2(14, 180), false],
		[Vector2(930, 470), Vector2(14, 180), false],
		[Vector2(500, 200), Vector2(140, 14), true],
		[Vector2(780, 200), Vector2(140, 14), true],
		[Vector2(500, 520), Vector2(140, 14), true],
		[Vector2(780, 520), Vector2(140, 14), true],
	],
	
	[
		[Vector2(640, 200), Vector2(200, 14), true],
		[Vector2(640, 520), Vector2(200, 14), true],
		[Vector2(300, 300), Vector2(120, 14), true],
		[Vector2(980, 300), Vector2(120, 14), true],
		[Vector2(300, 420), Vector2(120, 14), true],
		[Vector2(980, 420), Vector2(120, 14), true],
		[Vector2(450, 360), Vector2(14, 120), false],
		[Vector2(830, 360), Vector2(14, 120), false],
	],
	
	[
		[Vector2(300, 200), Vector2(100, 14), true],
		[Vector2(500, 200), Vector2(100, 14), true],
		[Vector2(780, 200), Vector2(100, 14), true],
		[Vector2(980, 200), Vector2(100, 14), true],
		[Vector2(400, 360), Vector2(14, 140), false],
		[Vector2(880, 360), Vector2(14, 140), false],
		[Vector2(300, 520), Vector2(100, 14), true],
		[Vector2(500, 520), Vector2(100, 14), true],
		[Vector2(780, 520), Vector2(100, 14), true],
		[Vector2(980, 520), Vector2(100, 14), true],
	],
	
	[
		[Vector2(280, 180), Vector2(100, 14), true],
		[Vector2(500, 180), Vector2(100, 14), true],
		[Vector2(780, 180), Vector2(100, 14), true],
		[Vector2(1000, 180), Vector2(100, 14), true],
		[Vector2(350, 280), Vector2(14, 100), false],
		[Vector2(550, 280), Vector2(14, 100), false],
		[Vector2(730, 280), Vector2(14, 100), false],
		[Vector2(930, 280), Vector2(14, 100), false],
		[Vector2(350, 440), Vector2(14, 100), false],
		[Vector2(550, 440), Vector2(14, 100), false],
		[Vector2(730, 440), Vector2(14, 100), false],
		[Vector2(930, 440), Vector2(14, 100), false],
		[Vector2(280, 540), Vector2(100, 14), true],
		[Vector2(500, 540), Vector2(100, 14), true],
		[Vector2(780, 540), Vector2(100, 14), true],
		[Vector2(1000, 540), Vector2(100, 14), true],
	]
]


var maze_spawn_positions = [
	
	[Vector2(350, 150), Vector2(500, 150), Vector2(780, 150), Vector2(930, 150),
	 Vector2(300, 300), Vector2(500, 300), Vector2(780, 300), Vector2(980, 300),
	 Vector2(300, 420), Vector2(500, 420), Vector2(780, 420), Vector2(980, 420),
	 Vector2(350, 570), Vector2(500, 570), Vector2(780, 570), Vector2(930, 570)],
	
	[Vector2(350, 150), Vector2(500, 150), Vector2(780, 150), Vector2(930, 150),
	 Vector2(300, 300), Vector2(550, 300), Vector2(730, 300), Vector2(980, 300),
	 Vector2(300, 420), Vector2(550, 420), Vector2(730, 420), Vector2(980, 420),
	 Vector2(350, 570), Vector2(500, 570), Vector2(780, 570), Vector2(930, 570)],

	[Vector2(350, 150), Vector2(550, 150), Vector2(730, 150), Vector2(930, 150),
	 Vector2(300, 300), Vector2(400, 360), Vector2(880, 360), Vector2(980, 300),
	 Vector2(300, 420), Vector2(400, 360), Vector2(880, 360), Vector2(980, 420),
	 Vector2(350, 570), Vector2(550, 570), Vector2(730, 570), Vector2(930, 570)],
	
	[Vector2(350, 150), Vector2(500, 150), Vector2(640, 280), Vector2(780, 150), Vector2(930, 150),
	 Vector2(300, 300), Vector2(550, 360), Vector2(730, 360), Vector2(980, 300),
	 Vector2(300, 420), Vector2(640, 440), Vector2(980, 420),
	 Vector2(350, 570), Vector2(500, 570), Vector2(780, 570), Vector2(930, 570)],
	
	[Vector2(350, 150), Vector2(450, 230), Vector2(640, 150), Vector2(830, 230), Vector2(930, 150),
	 Vector2(300, 330), Vector2(500, 360), Vector2(640, 330), Vector2(780, 360), Vector2(980, 330),
	 Vector2(300, 390), Vector2(500, 390), Vector2(640, 390), Vector2(780, 390), Vector2(980, 390),
	 Vector2(350, 570), Vector2(450, 490), Vector2(640, 570), Vector2(830, 490), Vector2(930, 570)]
]


var ghost_paths = [

	[[Vector2(250, 150), Vector2(1030, 150), Vector2(1030, 300), Vector2(250, 300)],  
	 [Vector2(1030, 420), Vector2(250, 420), Vector2(250, 570), Vector2(1030, 570)], 
	 [Vector2(250, 150), Vector2(250, 570), Vector2(500, 570), Vector2(500, 150)],   
	 [Vector2(1030, 150), Vector2(1030, 570), Vector2(780, 570), Vector2(780, 150)]],
	
	[[Vector2(250, 150), Vector2(640, 150), Vector2(640, 570), Vector2(250, 570)],   
	 [Vector2(1030, 150), Vector2(640, 150), Vector2(640, 570), Vector2(1030, 570)], 
	 [Vector2(250, 300), Vector2(1030, 300), Vector2(1030, 420), Vector2(250, 420)],  
	 [Vector2(400, 150), Vector2(400, 570), Vector2(880, 570), Vector2(880, 150)]],  
	
	[[Vector2(250, 150), Vector2(1030, 150), Vector2(1030, 360), Vector2(250, 360)], 
	 [Vector2(1030, 360), Vector2(250, 360), Vector2(250, 570), Vector2(1030, 570)],  
	 [Vector2(350, 200), Vector2(930, 200), Vector2(930, 520), Vector2(350, 520)],    
	 [Vector2(250, 250), Vector2(500, 250), Vector2(500, 470), Vector2(250, 470)]],   
		
	[[Vector2(250, 150), Vector2(640, 150), Vector2(640, 360), Vector2(250, 360)],    
	 [Vector2(1030, 150), Vector2(640, 150), Vector2(640, 360), Vector2(1030, 360)],  
	 [Vector2(250, 360), Vector2(640, 360), Vector2(640, 570), Vector2(250, 570)],    
	 [Vector2(1030, 360), Vector2(640, 360), Vector2(640, 570), Vector2(1030, 570)]], 
	
	[[Vector2(250, 150), Vector2(500, 150), Vector2(500, 400), Vector2(250, 400), Vector2(250, 570), Vector2(400, 570)],  
	 [Vector2(1030, 150), Vector2(780, 150), Vector2(780, 400), Vector2(1030, 400), Vector2(1030, 570), Vector2(880, 570)],
	 [Vector2(400, 200), Vector2(880, 200), Vector2(880, 520), Vector2(400, 520)],    
	 [Vector2(550, 150), Vector2(550, 570), Vector2(730, 570), Vector2(730, 150)]]    
]


var orb_spawn_positions = [
	Vector2(220, 130), Vector2(1060, 130),  
	Vector2(220, 590), Vector2(1060, 590), 
]

@onready var player = $Player
@onready var letters_container = $LettersContainer
@onready var walls_container = $WallsContainer
@onready var ghosts_container = $GhostsContainer
@onready var orbs_container = $OrbsContainer
@onready var ui = $UI
@onready var camera = $Camera2D
@onready var outer_walls = $OuterWalls

var letter_scene = preload("res://scenes/letter_pickup.tscn")
var ghost_scene = preload("res://scenes/time_ghost.tscn")
var orb_scene = preload("res://scenes/time_orb.tscn")
var wall_scene = preload("res://scenes/wall_segment.tscn")

func _ready():
	_show_start_screen()

func _process(delta):
	if screen_shake > 0:
		screen_shake -= delta * 10
		if camera:
			camera.offset = Vector2(randf_range(-4, 4), randf_range(-4, 4)) * screen_shake
		if screen_shake <= 0:
			screen_shake = 0
			if camera:
				camera.offset = Vector2.ZERO
	
	if not game_started or not game_active or game_over:
		return
	
	time_remaininng -= delta
	_update_timer_display()
	
	if time_remaininng <= 0:
		_on_time_up()

func _input(event):
	if event is InputEventKey and event.pressed:
		if not game_started:
			if event.keycode == KEY_SPACE:
				_start_game()
		elif game_over:
			if event.keycode == KEY_SPACE:
				_restart_game()

func _show_start_screen():
	game_started = false
	player.visible = false
	_clear_all()

func _clear_all():
	for child in letters_container.get_children():
		child.queue_free()
	for child in walls_container.get_children():
		child.queue_free()
	for child in ghosts_container.get_children():
		child.queue_free()
	for child in orbs_container.get_children():
		child.queue_free()

func _start_game():
	game_started = true
	player.visible = true
	current_level = 1
	words_in_level = 0
	ui.show_game_ui()
	_apply_level_theme()
	start_new_round()

func _apply_level_theme():
	var settings = level_settings[min(current_level, 5)]
	var color = settings["color"]
	
	# Update outer walls color
	for wall in outer_walls.get_children():
		var wall_rect = wall.get_node_or_null("Wall")
		var glow_rect = wall.get_node_or_null("Glow")
		if wall_rect:
			wall_rect.color = color
		if glow_rect:
			glow_rect.color = Color(color.r, color.g, color.b, 0.3)
	
	ui.set_level(current_level, color)

func _build_maze():
	
	for child in walls_container.get_children():
		child.queue_free()
	
	
	if current_level <= 2:
		current_maze_index = randi() % 2 
	elif current_level <= 4:
		current_maze_index = 1 + randi() % 2  
	else:
		current_maze_index = 2 + randi() % 3  
	
	var maze = maze_layouts[current_maze_index]
	var settings = level_settings[min(current_level, 5)]
	var color = settings["color"]
	
	for wall_def in maze:
		var wall = wall_scene.instantiate()
		wall.position = wall_def[0]
		walls_container.add_child(wall)  
		wall.setup(wall_def[1], color) 

func start_new_round():
	_clear_all()
	_build_maze()
	
	var settings = level_settings[min(current_level, 5)]
	
	
	var word_pool = settings["words"]
	current_question_key = word_pool[randi() % word_pool.size()]
	current_answer = VocabData.VOCABULARY[current_question_key]
	collected_letters = ""
	next_letter_index = 0
	max_time = settings["time"]
	time_remaininng = max_time
	game_active = true
	game_over = false
	
	ui.set_prompt(VocabData.PROMPTS[current_question_key])
	ui.set_round(round_number)
	_update_progress_display()
	ui.set_message("")
	
	
	player.position = Vector2(640, 360)
	
	spawnofletters(settings["decoys"])
	ghosts_spawns(settings["ghosts"], settings["ghost_speed"])
	spawn_orbs(settings["orbs"])

func spawnofletters(num_decoys: int):
	var letters_to_spawn = []
	for c in current_answer:
		letters_to_spawn.append(c)
	
	var decoys = ["A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"]
	for letter in letters_to_spawn:
		decoys.erase(letter)
	
	for i in range(num_decoys):
		if decoys.size() > 0:
			var idx = randi() % decoys.size()
			letters_to_spawn.append(decoys[idx])
			decoys.remove_at(idx)
	
	var positions = maze_spawn_positions[current_maze_index].duplicate()
	positions.shuffle()
	
	for i in range(letters_to_spawn.size()):
		if i >= positions.size():
			break
		var letter_instance = letter_scene.instantiate()
		letter_instance.position = positions[i]
		letter_instance.set_letter(letters_to_spawn[i])
		letter_instance.letter_collected.connect(_on_letter_collected)
		letters_container.add_child(letter_instance)

func ghosts_spawns(num_ghosts: int, ghost_speed: float):
	var paths = ghost_paths[current_maze_index]
	for i in range(min(num_ghosts, paths.size())):
		var ghost = ghost_scene.instantiate()
		ghost.set_path(paths[i])
		ghost.set_speed(ghost_speed)
		ghost.player_hit.connect(_on_ghost_hit)
		ghosts_container.add_child(ghost)

func spawn_orbs(num_orbs: int):
	var positions = orb_spawn_positions.duplicate()
	positions.shuffle()
	
	for i in range(min(num_orbs, positions.size())):
		var orb = orb_scene.instantiate()
		orb.position = positions[i]
		orb.orb_collected.connect(_on_orb_collected)
		orbs_container.add_child(orb)

func _on_letter_collected(letter: String, pickup_node: Area2D):
	if not game_active or game_over:
		return
	
	var expected_letter = current_answer[next_letter_index]
	
	if letter == expected_letter:
		collected_letters += letter
		next_letter_index += 1
		combo += 1
		if combo > best_combo:
			best_combo = combo
		
		var combo_bonus = combo * 5
		score += 10 + combo_bonus
		
		_update_progress_display()
		ui.set_score(score)
		ui.set_combo(combo)
		ui.set_message("+" + str(10 + combo_bonus), Color(0.3, 1, 0.3))
		ui.pulse_progress()
		
		pickup_node.collect_success()
		
		if next_letter_index >= current_answer.length():
			_on_word_complete()
	else:
		total_errors += 1
		combo = 0
		time_remaininng -= 3.0
		screen_shake = 1.0
		
		ui.set_combo(0)
		#if wordman hits wrong letter it will looses 3 sec from timer
		ui.set_message("-3 SEC", Color(1, 0.3, 0.3))
		ui.flash_timer()
		
		pickup_node.collect_fail()

func _on_ghost_hit():
	if not game_active or game_over:
		return
	time_remaininng -= 5.0
	screen_shake = 1.5
	combo = 0
	ui.set_combo(0)
	#if wordman hits the ghosts it will loose 5 seconds
	ui.set_message("GHOST! -5 SEC", Color(0.8, 0.2, 0.8))
	ui.flash_timer()

func _on_orb_collected():
	if not game_active or game_over:
		return
	time_remaininng = min(time_remaininng + 5.0, max_time + 10)
	#if wordman hits the power it will get 5  seconds added to the timer
	ui.set_message("+5 SEC!", Color(1, 0.85, 0.2))
	score += 25

func _update_progress_display():
	var display = ""
	for i in range(current_answer.length()):
		if i < collected_letters.length():
			display += collected_letters[i]
		else:
			display += "_"
		if i < current_answer.length() - 1:
			display += " "
	ui.set_progress(display)

func _update_timer_display():
	var ratio = time_remaininng / max_time
	ui.set_timer(time_remaininng, ratio)

func _on_word_complete():
	words_completed += 1
	words_in_level += 1
	round_number += 1
	var time_bonus = int(time_remaininng) * 10
	score += time_bonus + 50
	
	if score > high_score:
		high_score = score
	
	ui.set_score(score)
	
	
	if words_in_level >= words_per_level and current_level < 5:
		current_level += 1
		words_in_level = 0
		ui.set_message("LEVEL " + str(current_level) + "!", Color(1, 0.85, 0.2))
		_apply_level_theme()
	else:
		ui.set_message("RICHTIG! +" + str(time_bonus + 50), Color(0.3, 1, 0.5))
	
	game_active = false
	
	await get_tree().create_timer(1.5).timeout
	start_new_round()

func _on_time_up():
	game_over = true
	game_active = false
	
	
	if score > high_score:
		high_score = score

	for ghost in ghosts_container.get_children():
		ghost.stop()
	
	ui.show_game_over(current_answer, words_completed, score, high_score, best_combo, current_level)

func _restart_game():
	score = 0
	words_completed = 0
	total_errors = 0
	combo = 0
	best_combo = 0
	round_number = 1
	current_level = 1
	words_in_level = 0
	game_over = false
	ui.hide_game_over()
	ui.set_score(0)
	ui.set_combo(0)
	_apply_level_theme()
	start_new_round()
