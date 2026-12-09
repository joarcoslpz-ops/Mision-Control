extends Node
## Autoload "MissionManager". Controla la mision activa.

signal mission_started(mission: MissionData)
signal objective_updated(obj_id: String, current: int, target: int)
signal event_started(event_id: StringName)
signal mission_completed(mission: MissionData)
signal mission_failed(mission: MissionData, reason: String)

var active: MissionData
var time_left := 0.0
var completed: Array[StringName] = [&"__none__"]
var _event_timer := Timer.new()

func _ready() -> void:
	add_child(_event_timer)
	_event_timer.wait_time = 10.0
	_event_timer.timeout.connect(_on_event_check)

func check_ship(ship: Dictionary, m: MissionData) -> Dictionary:
	var missing: Array[String] = []
	var r := m.ship_requirements
	if ship.get("fuel", 0) < r.get("min_fuel", 0): missing.append("Combustible minimo %d" % r["min_fuel"])
	if ship.get("cargo", 0) < r.get("min_cargo", 0): missing.append("Carga minima %d" % r["min_cargo"])
	if ship.get("hull", 0) < r.get("min_hull", 0): missing.append("Casco minimo %d" % r["min_hull"])
	for part in r.get("required_parts", []):
		if part not in ship.get("parts", []): missing.append("Falta pieza: %s" % part)
	return {"ok": missing.is_empty(), "missing": missing}

func start(m: MissionData) -> void:
	for o in m.objectives:
		o["current"] = 0
	active = m
	time_left = m.time_limit
	_event_timer.start()
	mission_started.emit(m)

func _process(delta: float) -> void:
	if active and active.time_limit > 0.0:
		time_left -= delta
		if time_left <= 0.0:
			fail("Se acabo el tiempo")

func add_progress(obj_id: String, amount: int = 1) -> void:
	if not active: return
	for o in active.objectives:
		if o["id"] == obj_id:
			o["current"] = min(o["current"] + amount, o["target"])
			objective_updated.emit(obj_id, o["current"], o["target"])
	if active.objectives.all(func(o): return o["current"] >= o["target"]):
		_complete()

func _complete() -> void:
	_event_timer.stop()
	completed.append(active.id)
	mission_completed.emit(active)
	active = null

func fail(reason: String) -> void:
	if not active: return
	_event_timer.stop()
	mission_failed.emit(active, reason)
	active = null

func _on_event_check() -> void:
	if not active: return
	var id: StringName
	match active.planet:
		&"mars": id = MarsEvents.roll(active.events)
		&"asteroids": id = AsteroidEvents.roll(active.events)
		_: id = MoonEvents.roll(active.events)
	if id != &"":
		event_started.emit(id)
