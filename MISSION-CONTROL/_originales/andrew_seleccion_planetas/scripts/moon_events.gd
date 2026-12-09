class_name MoonEvents
## Eventos y desafíos de exploración lunar.
## Cada evento: probabilidad por chequeo, duración y efecto.

const EVENTS := {
	&"micrometeorites": {
		"text": "¡Lluvia de micrometeoritos! Protege el casco.",
		"chance": 0.20, "duration": 8.0,
		"effect": {"hull_damage_per_sec": 2.0},
		"counter": "shield",          # una pieza que lo reduce
	},
	&"solar_flare": {
		"text": "Llamarada solar: los sistemas fallan unos segundos.",
		"chance": 0.10, "duration": 6.0,
		"effect": {"controls_disabled": true, "energy_drain_per_sec": 5.0},
		"counter": "battery",
	},
	&"crater_collapse": {
		"text": "El borde del cráter se derrumba. ¡Despega o muévete!",
		"chance": 0.12, "duration": 5.0,
		"effect": {"ground_unstable": true, "hull_damage_per_sec": 4.0},
		"counter": "",
	},
}

static func roll(allowed: Array[StringName]) -> StringName:
	for id in allowed:
		if randf() < EVENTS[id]["chance"]:
			return id
	return &""
