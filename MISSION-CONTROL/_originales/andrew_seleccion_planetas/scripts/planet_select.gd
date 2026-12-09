extends Control
## Seleccion de planetas. Al elegir un planeta (o una mision) empieza una
## campana: las misiones se juegan seguidas hasta terminar el planeta.
## Los botones salen de escenas (planet_button.tscn y mission_button.tscn)
## para que el equipo de diseno los pueda decorar con imagenes.

const PLANET_BUTTON := preload("res://scenes/missions/planet_button.tscn")
const MISSION_BUTTON := preload("res://scenes/missions/mission_button.tscn")

const PLANETS := {
	&"moon": {"name": "Luna", "unlock": &"__none__"},
	&"mars": {"name": "Marte", "unlock": &"moon_3"},
	&"asteroids": {"name": "Asteroides", "unlock": &"mars_3"},
}

@onready var list: VBoxContainer = $VBoxContainer
@onready var info: Label = $Info
@onready var build_btn: Button = $BuildButton

var _missions: Array[MissionData] = []

func _ready() -> void:
	build_btn.text = "Escoger nave"
	build_btn.disabled = true
	build_btn.pressed.connect(_go_to_ship_builder)

	for id in PLANETS:
		var b := PLANET_BUTTON.instantiate() as Button
		b.text = PLANETS[id]["name"]
		b.disabled = PLANETS[id]["unlock"] not in MissionManager.completed
		b.pressed.connect(_start_planet.bind(id))
		list.add_child(b)
	if GameState.campaign_active():
		_show_campaign()
	elif GameState.message != "":
		info.text = GameState.message
		GameState.message = ""

func _missions_of(planet: StringName) -> Array[MissionData]:
	var result: Array[MissionData] = []
	match planet:
		&"moon": result = MoonMissions.get_all()
		&"mars": result = MarsMissions.get_all()
		&"asteroids": result = AsteroidMissions.get_all()
	return result

func _start_planet(planet: StringName) -> void:
	_missions = _missions_of(planet)
	_build_mission_buttons()
	_start_from(0)

func _build_mission_buttons() -> void:
	for c in list.get_children():
		if c.has_meta("mission"):
			c.queue_free()
	for i in _missions.size():
		var m := _missions[i]
		var b := MISSION_BUTTON.instantiate() as Button
		b.set_meta("mission", true)
		b.text = m.title
		b.disabled = not (i == 0 or _missions[i - 1].id in MissionManager.completed)
		b.pressed.connect(_start_from.bind(i))
		list.add_child(b)

func _start_from(index: int) -> void:
	GameState.start_campaign(_missions, index)
	_show_campaign()

func _show_campaign() -> void:
	var m := GameState.selected_mission
	var goals := ""
	for o in m.objectives:
		goals += "- %s\n" % o["text"]
	var header := ""
	if GameState.message != "":
		header = GameState.message + "\n\n"
		GameState.message = ""
	info.text = "%sMision %d de %d: %s\n%s\nTiempo: %ss\n\nObjetivos:\n%s" % [
		header, GameState.campaign_index + 1, GameState.campaign.size(),
		m.title, m.description, int(m.time_limit), goals]
	build_btn.disabled = false

func _go_to_ship_builder() -> void:
	if ResourceLoader.exists(GameState.SHIP_SCENE):
		get_tree().change_scene_to_file(GameState.SHIP_SCENE)
	else:
		info.text += "\n(El constructor de naves todavia no esta disponible.)"
