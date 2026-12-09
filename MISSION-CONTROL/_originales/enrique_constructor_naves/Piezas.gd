class_name Componente
extends Resource

enum Tipo { MOTOR, COMBUSTIBLE, INSTRUMENTO }

@export var nombre: String = "Pieza Nueva"
@export var tipo: Tipo = Tipo.MOTOR
@export var masa: float = 10.0
@export var costo: int = 100
@export var capacidad: float = 50.0
