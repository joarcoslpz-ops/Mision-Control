extends Node
## Autoload "GameState". Guarda la mision elegida y controla la campana
## (las misiones de un planeta, una tras otra).

const MENU_SCENE := "res://scenes/missions/planet_select.tscn"
const SHIP_SCENE := "res://scenes/ship/ship_builder.tscn"
const PLANET_NAMES := {&"moon": "Luna", &"mars": "Marte", &"asteroids": "Asteroides"}

var selected_mission: MissionData
var campaign: Array[MissionData] = []
var campaign_index := 0
var message := ""

func _ready() -> void:
	MissionManager.mission_completed.connect(_on_mission_completed)
	MissionManager.mission_failed.connect(_on_mission_failed)

func campaign_active() -> bool:
	return not campaign.is_empty()

func start_campaign(missions: Array[MissionData], index: int) -> void:
	campaign = missions
	campaign_index = index
	selected_mission = campaign[index]

func _on_mission_completed(_m: MissionData) -> void:
	if not campaign_active():
		return
	campaign_index += 1
	if campaign_index < campaign.size():
		selected_mission = campaign[campaign_index]
		message = "Mision completada. Sigue la siguiente."
		_open_ship_or_menu()
	else:
		finish_campaign()

func _on_mission_failed(_m: MissionData, reason: String) -> void:
	if not campaign_active():
		return
	campaign = []
	campaign_index = 0
	selected_mission = null
	message = "Mision fallida: %s. Elige de nuevo." % reason
	get_tree().change_scene_to_file(MENU_SCENE)

func finish_campaign() -> void:
	var planet: StringName = campaign[0].planet if campaign_active() else &""
	message = "Campana de %s completada. Elige otro planeta." % PLANET_NAMES.get(planet, "")
	campaign = []
	campaign_index = 0
	selected_mission = null
	get_tree().change_scene_to_file(MENU_SCENE)

func _open_ship_or_menu() -> void:
	if ResourceLoader.exists(SHIP_SCENE):
		get_tree().change_scene_to_file(SHIP_SCENE)
	else:
		get_tree().change_scene_to_file(MENU_SCENE)
