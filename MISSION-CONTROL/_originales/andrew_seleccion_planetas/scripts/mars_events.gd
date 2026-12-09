class_name MarsEvents
## Eventos y desafios de exploracion en Marte.

const EVENTS := {
	&"atmospheric_turbulence": {
		"text": "Turbulencia atmosferica: la nave se sacude.",
		"chance": 0.20, "duration": 7.0,
		"effect": {"hull_damage_per_sec": 1.5, "control_shake": true},
		"counter": "heat_shield",
	},
	&"dust_storm": {
		"text": "Tormenta de polvo: los paneles solares casi no cargan.",
		"chance": 0.18, "duration": 15.0,
		"effect": {"solar_power_multiplier": 0.3, "visibility": 0.4},
		"counter": "battery",
	},
	&"rover_stuck": {
		"text": "El rover quedo atascado en la arena.",
		"chance": 0.15, "duration": 10.0,
		"effect": {"rover_speed": 0.0},
		"counter": "radar",
	},
}

static func roll(allowed: Array[StringName]) -> StringName:
	for id in allowed:
		if randf() < EVENTS[id]["chance"]:
			return id
	return &""
