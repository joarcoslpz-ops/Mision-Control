class_name AsteroidMissions
## Misiones de los asteroides, en orden de dificultad.

static func get_all() -> Array[MissionData]:
	return [_m1(), _m2(), _m3()]

static func _m1() -> MissionData:
	var m := MissionData.new()
	m.id = &"asteroids_1"
	m.planet = &"asteroids"
	m.title = "Cruce del cinturon"
	m.description = "Cruza el cinturon de asteroides y llega hasta Ceres."
	m.objectives = [
		{"id": "zones", "text": "Cruzar 3 zonas del cinturon", "target": 3, "current": 0},
		{"id": "arrive", "text": "Llegar al asteroide Ceres", "target": 1, "current": 0},
	]
	m.fail_conditions = ["Casco en 0", "Sin combustible", "Se acaba el tiempo"]
	m.time_limit = 300.0
	m.ship_requirements = {"min_fuel": 150, "min_cargo": 10, "min_hull": 80, "required_parts": ["advanced_engine", "shield", "radar"]}
	m.events = [&"asteroid_shower", &"gravity_pull"]
	m.reward = {"credits": 1800, "parts": ["grapple"]}
	m.unlocks = &"asteroids_2"
	return m

static func _m2() -> MissionData:
	var m := MissionData.new()
	m.id = &"asteroids_2"
	m.planet = &"asteroids"
	m.title = "Mineria de metales"
	m.description = "Aterriza en un asteroide, extrae mineral y cargalo en la nave."
	m.objectives = [
		{"id": "land", "text": "Aterrizar en el asteroide", "target": 1, "current": 0},
		{"id": "ore", "text": "Extraer 5 muestras de mineral", "target": 5, "current": 0},
		{"id": "load", "text": "Cargar el mineral en la nave", "target": 1, "current": 0},
	]
	m.fail_conditions = ["Casco en 0", "Se acaba el tiempo", "Carga insuficiente para el mineral"]
	m.time_limit = 420.0
	m.ship_requirements = {"min_fuel": 160, "min_cargo": 50, "min_hull": 80, "required_parts": ["advanced_engine", "shield", "radar", "drill", "cargo_bay", "grapple"]}
	m.events = [&"asteroid_shower", &"gravity_pull", &"signal_loss"]
	m.reward = {"credits": 2500, "parts": ["thrusters"]}
	m.unlocks = &"asteroids_3"
	return m

static func _m3() -> MissionData:
	var m := MissionData.new()
	m.id = &"asteroids_3"
	m.planet = &"asteroids"
	m.title = "Desviar el asteroide"
	m.description = "Un asteroide amenaza la Tierra. Instala propulsores para desviarlo."
	m.objectives = [
		{"id": "anchor", "text": "Anclarse al asteroide", "target": 1, "current": 0},
		{"id": "thrusters", "text": "Instalar 3 propulsores", "target": 3, "current": 0},
		{"id": "escape", "text": "Alejarse a distancia segura", "target": 1, "current": 0},
		{"id": "confirm", "text": "Confirmar el desvio", "target": 1, "current": 0},
	]
	m.fail_conditions = ["El asteroide impacta (se acaba el tiempo)", "Casco en 0", "Sin combustible"]
	m.time_limit = 540.0
	m.ship_requirements = {"min_fuel": 200, "min_cargo": 60, "min_hull": 100, "required_parts": ["advanced_engine", "shield", "radar", "drill", "cargo_bay", "grapple", "thrusters"]}
	m.events = [&"asteroid_shower", &"gravity_pull", &"signal_loss"]
	m.reward = {"credits": 4000, "parts": []}
	m.unlocks = &""
	return m
