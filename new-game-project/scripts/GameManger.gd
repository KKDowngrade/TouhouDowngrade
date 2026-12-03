extends Node

const SAVE_PATH: String = "user://save_data.tres"

var game_win: bool = false
var life: int = 3
var bombs: int = 3
var score: int = 0
var scratch: int = 0
var power: int = 0
var life_settings: int = 3
var bomb_settings: int = 3
var online_save: bool = true
var game_config: ConfigFile
var bomb_used: bool = false
var mobile_mode: bool = false
@export var game_data: GameData = GameData.new()


func _ready() -> void:
	load_data()
	EventBus.scored.connect(_on_player_scored)
	EventBus.game_finished.connect(_on_game_finished)
	EventBus.life_lost.connect(_life_losted)
	EventBus.power_uped.connect(_on_power_updated)
	EventBus.scratched.connect(_on_scratched)
	
	load_game_config()
	
#	TranslationServer.set_locale("pt")

func _on_player_scored(score_player: int) -> void:
	score = score_player


func _life_losted(lifes: int) -> void:
	life = lifes


func save_data() -> void:
	
	ResourceSaver.save(game_data, SAVE_PATH)
	
func save_default_data() -> void:
	var _game_data: GameData = GameData.new()
	_game_data.ranking[999] = "DOW"
	_game_data.ranking[13] = "MAU"
	_game_data.ranking[1] = "HUM"
	_game_data.ranking[77] = "BLUT"
	_game_data.ranking[79] = "ANA"
	_game_data.ranking[76] = "LUU"
	_game_data.ranking[72] = "NAD"
	_game_data.ranking[99] = "BIA"
	_game_data.ranking[71] = "GOS"
	_game_data.ranking[78] = "LPP"

	game_data = _game_data
	save_data()

func load_data() -> void:
	if ResourceLoader.exists(SAVE_PATH):
		game_data = ResourceLoader.load(SAVE_PATH)
	else:
		save_default_data()	
	
	
	var _save: Resource = ResourceLoader.load(SAVE_PATH)
	
	if _save == null:
		save_default_data()
		
	else:
		game_data = _save
		
		
func get_game_data() -> GameData:
	return game_data



func _on_game_finished() -> void:
	pass
	
	
func _on_score_recorded(player_name: String) -> void:
	game_data.ranking[game_data.score] = player_name
	
	
func _on_power_updated(new_power: int) -> void:
	print(power)
	power = new_power
	
	
func _on_scratched(scratchs: int) -> void:
	scratch += scratchs
	
	
func load_game_config() -> void:
	var config = ConfigFile.new()

	# Load data from a file.
	var err = config.load("user://game_config.cfg")

	# If the file didn't load, ignore it.
	if err != OK:
		save_game_config()
	else:
		game_config = config
	# Iterate over all sections.
	online_save = game_config.get_value("settings","online_save")
	
func save_game_config() -> void:
	
	if game_config == null:
		print("config_is_null")
		var config = ConfigFile.new()
		config.set_value("settings","online_save",online_save)
		config.save("user://game_config.cfg")
		game_config = config
	else:
		game_config.set_value("settings","online_save",online_save)
		game_config.save("user://game_config.cfg")


func reset_game() -> void:
	life = life_settings
	bombs = bomb_settings
