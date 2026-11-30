extends Control

@onready
var movement=ConfigFileHandler.load_gamerules("gamerule-movement")
var temperature=ConfigFileHandler.load_gamerules("gamerule-temperature")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	$MarginContainer/VBoxContainer/maxAirJumpsContainer/SpinBox.value=movement.maxAirJumps
	$MarginContainer/VBoxContainer/maxStaminaContainer/SpinBox.value=movement.maxStamina
	$MarginContainer/VBoxContainer/staminaPerJumpContainer/SpinBox.value=movement.staminaPerJump
	$MarginContainer/VBoxContainer/staminaRecoveryContainer/SpinBox.value=movement.staminaRecoveryRate
	$MarginContainer/VBoxContainer/maxTemperatureContainer/SpinBox.value=temperature.maxTemperature
	$MarginContainer/VBoxContainer/heatingRateContainer/SpinBox.value=temperature.heatingRate
	$MarginContainer/VBoxContainer/coolingRateContainer/SpinBox.value=temperature.coolingRate


func _on_save_pressed() -> void:
	movement.maxAirJumps=$MarginContainer/VBoxContainer/maxAirJumpsContainer/SpinBox.value
	movement.maxStamina=$MarginContainer/VBoxContainer/maxStaminaContainer/SpinBox.value
	movement.staminaPerJump=$MarginContainer/VBoxContainer/staminaPerJumpContainer/SpinBox.value
	movement.staminaRecoveryRate=$MarginContainer/VBoxContainer/staminaRecoveryContainer/SpinBox.value
	temperature.maxTemperature=$MarginContainer/VBoxContainer/maxTemperatureContainer/SpinBox.value
	temperature.heatingRate=$MarginContainer/VBoxContainer/heatingRateContainer/SpinBox.value
	temperature.coolingRate=$MarginContainer/VBoxContainer/coolingRateContainer/SpinBox.value
	ConfigFileHandler.save_gamerules("gamerule-movement", "maxAirJumps", movement.maxAirJumps)
	ConfigFileHandler.save_gamerules("gamerule-movement", "maxStamina", movement.maxStamina)
	ConfigFileHandler.save_gamerules("gamerule-movement", "staminaPerJump", movement.staminaPerJump)
	ConfigFileHandler.save_gamerules("gamerule-movement", "staminaRecoveryRate", movement.staminaRecoveryRate)
	ConfigFileHandler.save_gamerules("gamerule-temperature", "temperature.maxTemperature", temperature.maxTemperature)
	ConfigFileHandler.save_gamerules("gamerule-temperature", "heatingRate", temperature.heatingRate)
	ConfigFileHandler.save_gamerules("gamerule-temperature", "coolingRate", temperature.coolingRate)
