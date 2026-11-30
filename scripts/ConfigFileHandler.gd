extends Node

var config = ConfigFile.new()
var gamerules = ConfigFile.new()
const SETTINGS_FILE_PATH = "user://settings.ini"
const SERVER_GAMERULES_FILE_PATH = "user://gamerules.ini"

func _ready():
	if !FileAccess.file_exists(SETTINGS_FILE_PATH):
		config.set_value("keybinding", "left", "A")
		config.set_value("keybinding", "right", "D")
		config.set_value("keybinding", "up", "W")
		config.set_value("keybinding", "down", "S")
		config.set_value("keybinding", "jump", "Space")
		config.set_value("keybinding", "sensitivity", 0.25)
		
		config.set_value("audio", "master_volume", 1.0)
		
		config.set_value("misc", "fov", 75.0)
		config.set_value("misc", "autoBhop", true)
		config.set_value("misc", "fahrenheit", false)
		config.set_value("misc", "interlace", false)
		
		config.save(SETTINGS_FILE_PATH)
	else:
		config.load(SETTINGS_FILE_PATH)
	
	if !FileAccess.file_exists(SERVER_GAMERULES_FILE_PATH):
		gamerules.set_value("gamerule-movement", "maxAirJumps", 1)
		gamerules.set_value("gamerule-movement", "maxStamina", 18)
		gamerules.set_value("gamerule-movement", "staminaPerJump", 2)
		gamerules.set_value("gamerule-movement", "staminaRecoveryRate", 1)
		
		gamerules.set_value("gamerule-temperature", "maxTemperature", 36.60)
		gamerules.set_value("gamerule-temperature", "heatingRate", 3.0)
		gamerules.set_value("gamerule-temperature", "coolingRate", 2.0)
		
		gamerules.save(SERVER_GAMERULES_FILE_PATH)
	else:
		gamerules.load(SERVER_GAMERULES_FILE_PATH)

func save_setting(where: String, key: String, value):
	config.set_value(where, key, value)
	config.save(SETTINGS_FILE_PATH)

func save_gamerules(where: String, key: String, value):
	gamerules.set_value(where, key, value)
	gamerules.save(SERVER_GAMERULES_FILE_PATH)

func load_settings(where):
	config.load(SETTINGS_FILE_PATH)
	var setting = {}
	for key in config.get_section_keys(where):
		setting[key] = config.get_value(where, key)
	return setting

func load_gamerules(where):
	gamerules.load(SERVER_GAMERULES_FILE_PATH)
	var gamerule = {}
	for key in gamerules.get_section_keys(where):
		gamerule[key] = gamerules.get_value(where, key)
	return gamerule
