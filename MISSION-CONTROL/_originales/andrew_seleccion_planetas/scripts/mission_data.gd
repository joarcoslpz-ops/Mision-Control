class_name MissionData
extends Resource
## Estructura base de una misión (se reutiliza para Marte y asteroides).

@export var id: StringName
@export var planet: StringName
@export var title: String
@export_multiline var description: String
## Cada objetivo: {id, text, target, current}
@export var objectives: Array[Dictionary] = []
@export var fail_conditions: Array[String] = []
@export var time_limit: float = 0.0            # 0 = sin límite
## Requisitos que debe cumplir la nave construida
## Claves: min_fuel, min_cargo, min_hull, required_parts (Array)
@export var ship_requirements: Dictionary = {}
@export var events: Array[StringName] = []
@export var reward: Dictionary = {}            # {credits, parts}
@export var unlocks: StringName = &""          # id de la siguiente misión
