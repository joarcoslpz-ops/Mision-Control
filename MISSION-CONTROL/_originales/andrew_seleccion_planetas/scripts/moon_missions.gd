class_name MoonMissions
## Misiones de la Luna, en orden de dificultad.

static func get_all() -> Array[MissionData]:
	return [_m1(), _m2(), _m3()]

static func _m1() -> MissionData:
	var m := MissionData.new()
	m.id = &"moon_1"
	m.planet = &"moon"
	m.title = "Alunizaje de reconocimiento"
	m.description = "Aterriza con suavidad en el Mar de la Tranquilidad."
	m.objectives = [
		{"id": "land", "text": "Aterrizar a menos de 3 m/s", "target": 1, "current": 0},
	]
	m.fail_conditions = ["Velocidad de impacto > 3 m/s", "Sin combustible antes de aterrizar", "Casco en 0"]
	m.time_limit = 180.0
	m.ship_requirements = {"min_fuel": 40, "min_cargo": 0, "min_hull": 30, "required_parts": ["engine", "landing_legs"]}
	m.events = [&"micrometeorites"]
	m.reward = {"credits": 200, "parts": []}
	m.unlocks = &"moon_2"
	return m

static func _m2() -> MissionData:
	var m := MissionData.new()
	m.id = &"moon_2"
	m.planet = &"moon"
	m.title = "Recolección de regolito"
	m.description = "Reúne muestras de regolito y helio-3 en los cráteres."
	m.objectives = [
		{"id": "samples", "text": "Recolectar 5 muestras", "target": 5, "current": 0},
		{"id": "return", "text": "Regresar al punto de aterrizaje", "target": 1, "current": 0},
	]
	m.fail_conditions = ["Se acaba el tiempo", "Combustible en 0 lejos de la base", "Casco en 0"]
	m.time_limit = 300.0
	m.ship_requirements = {"min_fuel": 60, "min_cargo": 10, "min_hull": 40, "required_parts": ["engine", "landing_legs", "cargo_bay"]}
	m.events = [&"micrometeorites", &"solar_flare"]
	m.reward = {"credits": 450, "parts": ["drill"]}
	m.unlocks = &"moon_3"
	return m

static func _m3() -> MissionData:
	var m := MissionData.new()
	m.id = &"moon_3"
	m.planet = &"moon"
	m.title = "Hielo del polo sur"
	m.description = "Aterriza en un cráter sombreado y extrae hielo de agua."
	m.objectives = [
		{"id": "land_pole", "text": "Aterrizar en el cráter Shackleton", "target": 1, "current": 0},
		{"id": "ice", "text": "Extraer 3 bloques de hielo", "target": 3, "current": 0},
		{"id": "beacon", "text": "Instalar la baliza", "target": 1, "current": 0},
	]
	m.fail_conditions = ["Energía en 0 (la sombra no recarga paneles)", "Se acaba el tiempo", "Casco en 0"]
	m.time_limit = 420.0
	m.ship_requirements = {"min_fuel": 80, "min_cargo": 20, "min_hull": 60, "required_parts": ["engine", "landing_legs", "cargo_bay", "drill", "battery"]}
	m.events = [&"micrometeorites", &"solar_flare", &"crater_collapse"]
	m.reward = {"credits": 900, "parts": ["advanced_engine"]}
	m.unlocks = &"mars_1"  # abre Marte
	return m
