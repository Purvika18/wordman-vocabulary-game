extends CanvasLayer

@onready var start_screen = $StartScreen
@onready var game_ui = $GameUI
@onready var game_over_screen = $GameOverScreen
@onready var umlaut_hint_label: Label = $StartScreen/UmlautHintLabel
@onready var prompt_label = $GameUI/PromptPanel/PromptLabel
@onready var progress_label = $GameUI/ProgressContainer/ProgressLabel
@onready var timer_bar = $GameUI/TopBar/TimerContainer/TimerBar
@onready var timer_bar_fill = $GameUI/TopBar/TimerContainer/TimerBar/TimerFill
@onready var timer_label = $GameUI/TopBar/TimerContainer/TimerLabel
@onready var score_label = $GameUI/TopBar/ScoreLabel
@onready var combo_label = $GameUI/TopBar/ComboLabel
@onready var round_label = $GameUI/TopBar/RoundLabel
@onready var level_label = $GameUI/TopBar/LevelLabel
@onready var message_label = $GameUI/MessageLabel

@onready var go_answer_label = $GameOverScreen/Panel/AnswerLabel
@onready var go_stats_label = $GameOverScreen/Panel/StatsLabel
@onready var go_score_label = $GameOverScreen/Panel/ScoreLabel
@onready var go_level_label = $GameOverScreen/Panel/LevelLabel

var timer_flash_tween: Tween
var current_level_color: Color = Color(0.1, 0.5, 0.9)

func _ready():
	start_screen.visible = true
	game_ui.visible = false
	game_over_screen.visible = false
	
	if umlaut_hint_label:
		umlaut_hint_label.text = "💡HINT : ä=ae, ö=oe, ü=ue, ß=ss"
		umlaut_hint_label.visible = true

func show_game_ui():
	start_screen.visible = false
	game_ui.visible = true
	game_over_screen.visible = false

func set_level(level: int, color: Color):
	current_level_color = color
	level_label.text = "LEVEL " + str(level)
	level_label.modulate = color
	
	#hre we changes the animination level
	var tween = create_tween()
	tween.tween_property(level_label, "scale", Vector2(1.3, 1.3), 0.15)
	tween.tween_property(level_label, "scale", Vector2(1.0, 1.0), 0.15)

func set_prompt(text: String):
	prompt_label.text = text + " in German?"

func set_progress(text: String):
	progress_label.text = text

func set_timer(time: float, ratio: float):
	timer_label.text = str(int(ceil(time)))
	
	if timer_bar_fill:
		timer_bar_fill.scale.x = ratio
		
		if ratio > 0.5:
			timer_bar_fill.color = Color(0.2, 0.9, 0.4)
		elif ratio > 0.25:
			timer_bar_fill.color = Color(1.0, 0.8, 0.2)
		else:
			timer_bar_fill.color = Color(1.0, 0.3, 0.3)

func set_score(value: int):
	score_label.text = "SCORE: " + str(value)
	
	var tween = create_tween()
	tween.tween_property(score_label, "scale", Vector2(1.15, 1.15), 0.1)
	tween.tween_property(score_label, "scale", Vector2(1.0, 1.0), 0.1)

func set_combo(value: int):
	if value > 1:
		combo_label.text = "COMBO x" + str(value)
		combo_label.visible = true
		
		var tween = create_tween()
		tween.tween_property(combo_label, "scale", Vector2(1.2, 1.2), 0.1)
		tween.tween_property(combo_label, "scale", Vector2(1.0, 1.0), 0.1)
	else:
		combo_label.visible = false

func set_round(value: int):
	round_label.text = "ROUND " + str(value)

func set_message(text: String, color: Color = Color.WHITE):
	message_label.text = text
	message_label.modulate = color
	message_label.visible = true
	
	var tween = create_tween()
	tween.tween_property(message_label, "scale", Vector2(1.3, 1.3), 0.1)
	tween.tween_property(message_label, "scale", Vector2(1.0, 1.0), 0.1)
	tween.tween_interval(0.8)
	tween.tween_property(message_label, "modulate:a", 0.0, 0.3)

func flash_timer():
	if timer_flash_tween:
		timer_flash_tween.kill()
	
	timer_flash_tween = create_tween()
	timer_label.modulate = Color(1, 0.3, 0.3)
	timer_flash_tween.tween_property(timer_label, "scale", Vector2(1.3, 1.3), 0.1)
	timer_flash_tween.tween_property(timer_label, "scale", Vector2(1.0, 1.0), 0.1)
	timer_flash_tween.tween_property(timer_label, "modulate", Color.WHITE, 0.3)

func pulse_progress():
	var tween = create_tween()
	progress_label.modulate = Color(0.3, 1, 0.5)
	tween.tween_property(progress_label, "scale", Vector2(1.15, 1.15), 0.1)
	tween.tween_property(progress_label, "scale", Vector2(1.0, 1.0), 0.1)
	tween.tween_property(progress_label, "modulate", Color.WHITE, 0.2)

func show_game_over(answer: String, words: int, score: int, high_score: int, best_combo: int, level: int):
	game_over_screen.visible = true
	game_over_screen.modulate.a = 0
	
	go_answer_label.text = "The answer was: " + answer
	go_stats_label.text = "Words: " + str(words) + "  |  Best Combo: x" + str(best_combo)
	
	if score >= high_score and score > 0:
		go_score_label.text = "★ NEW HIGH SCORE! ★\nSCORE: " + str(score)
		go_score_label.modulate = Color(1, 0.85, 0, 1)
	else:
		go_score_label.text = "SCORE: " + str(score) + "\nHIGH SCORE: " + str(high_score)
		go_score_label.modulate = Color(1, 0.85, 0, 1)
	go_level_label.text = "Reached Level " + str(level)
	go_level_label.modulate = current_level_color
	
	var tween = create_tween()
	tween.tween_property(game_over_screen, "modulate:a", 1.0, 0.5)

func hide_game_over():
	game_over_screen.visible = false
