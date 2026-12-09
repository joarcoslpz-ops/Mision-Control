class_name MarsMissions
## Misiones de Marte, en orden de dificultad.

static func get_all() -> Array[MissionData]:
	return [_m1(), _m2(), _m3()]

static func _m1() -> MissionData:
	var m := MissionData.new()
	m.id = &"mars_1"
	m.planet = &"mars"
	m.title = "Entrada atmosferica"
	m.description = "Atraviesa la atmosfera de Marte y aterriza en el crater Jezero."
	m.objectives = [
		{"id": "corridor", "text": "Entrar por el corredor de descenso", "target": 1, "current": 0},
		{"id": "parachute", "text": "Abrir el paracaidas a tiempo", "target": 1, "current": 0},
		{"id": "land", "text": "Aterrizar a menos de 5 m/s", "target": 1, "current": 0},
	]
	m.fail_conditions = ["Escudo termico sobrecalentado", "Velocidad de impacto > 5 m/s", "Sin combustible", "Casco en 0"]
	m.time_limit = 240.0
	m.ship_requirements = {"min_fuel": 90, "min_cargo": 10, "min_hull": 70, "required_parts": ["engine", "landing_legs", "heat_shield", "parachute"]}
	m.events = [&"atmospheric_turbulence"]
	m.reward = {"credits": 700, "parts": ["rover"]}
	m.unlocks = &"mars_2"
	return m

static func _m2() -> MissionData:
	var m := MissionData.new()
	m.id = &"mars_2"
	m.planet = &"mars"
	m.title = "Rover en Jezero"
	m.description = "Despliega el rover, recolecta rocas y busca huellas de agua antigua."
	m.objectives = [
		{"id": "deploy", "text": "Desplegar el rover", "target": 1, "current": 0},
		{"id": "rocks", "text": "Recolectar 4 muestras de roca", "target": 4, "current": 0},
		{"id": "water", "text": "Encontrar 2 huellas de agua", "target": 2, "current": 0},
	]
	m.fail_conditions = ["Bateria del rover en 0", "Se acaba el tiempo", "Casco en 0"]
	m.time_limit = 420.0
	m.ship_requirements = {"min_fuel": 100, "min_cargo": 30, "min_hull": 70, "required_parts": ["engine", "landing_legs", "heat_shield", "parachute", "rover", "solar_panels"]}
	m.events = [&"atmospheric_turbulence", &"dust_storm", &"rover_stuck"]
	m.reward = {"credits": 1200, "parts": ["radar"]}
	m.unlocks = &"mars_3"
	return m

static func _m3() -> MissionData:
	var m := MissionData.new()
	m.id = &"mars_3"
	m.planet = &"mars"
	m.title = "Retorno de muestras"
	m.description = "Carga las muestras en el modulo de ascenso y despega hacia la orbita."
	m.objectives = [
		{"id": "tubes", "text": "Recoger 3 tubos de muestras", "target": 3, "current": 0},
		{"id": "load", "text": "Cargar las muestras en el modulo", "target": 1, "current": 0},
		{"id": "orbit", "text": "Alcanzar la orbita de Marte", "target": 1, "current": 0},
	]
	m.fail_conditions = ["Combustible insuficiente para el ascenso", "Tormenta de polvo mas de 20 s sin bateria", "Se acaba el tiempo", "Casco en 0"]
	m.time_limit = 600.0
	m.ship_requirements = {"min_fuel": 140, "min_cargo": 40, "min_hull": 90, "required_parts": ["advanced_engine", "landing_legs", "heat_shield", "parachute", "cargo_bay", "rover", "solar_panels"]}
	m.events = [&"atmospheric_turbulence", &"dust_storm", &"rover_stuck"]
	m.reward = {"credits": 2000, "parts": ["ascent_module"]}
	m.unlocks = &"asteroids_1"  # abre Asteroides
	return m
