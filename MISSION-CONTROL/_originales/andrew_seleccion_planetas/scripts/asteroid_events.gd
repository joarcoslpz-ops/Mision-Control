class_name AsteroidEvents
## Eventos y desafios de exploracion en el cinturon de asteroides.

const EVENTS := {
	&"asteroid_shower": {
		"text": "Lluvia de asteroides: esquiva las rocas.",
		"chance": 0.25, "duration": 8.0,
		"effect": {"hull_damage_per_sec": 3.0},
		"counter": "shield",
	},
	&"gravity_pull": {
		"text": "Atraccion gravitacional: la nave se desvia de su ruta.",
		"chance": 0.15, "duration": 6.0,
		"effect": {"ship_drift": true},
		"counter": "advanced_engine",
	},
	&"signal_loss": {
		"text": "Perdida de senal: el radar y el mapa dejan de funcionar.",
		"chance": 0.12, "duration": 8.0,
		"effect": {"radar_disabled": true, "minimap_off": true},
		"counter": "radar",
	},
}

static func roll(allowed: Array[StringName]) -> StringName:
	for id in allowed:
		if randf() < EVENTS[id]["chance"]:
			return id
	return &""
