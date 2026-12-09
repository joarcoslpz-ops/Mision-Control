extends Control

@export_group("Imágenes de Naves")
@export var img_transbordador: Texture2D
@export var img_cohete: Texture2D

@export_group("Catálogo de Piezas")
@export var lista_motores_datos: Array[Componente] = []
@export var lista_combustibles_datos: Array[Componente] = []
@export var lista_instrumentos_datos: Array[Componente] = []

@onready var vista_nave: Sprite2D = $VistaNave
@onready var boton_cambiar: Button = $BotonCambiarNave

@onready var label_nave: Label = $PanelMenu/LabelNave
@onready var lista_motores: OptionButton = $PanelMenu/ListaMotores
@onready var lista_combustible: OptionButton = $PanelMenu/ListaCombustible
@onready var lista_instrumentos: OptionButton = $PanelMenu/ListaInstrumentos
@onready var label_masa: Label = $PanelMenu/LabelMasa
@onready var label_costo: Label = $PanelMenu/LabelCosto
@onready var label_capacidades: Label = $PanelMenu/LabelCapacidades
@onready var boton_confirmar: Button = $PanelMenu/BotonConfirmar

var nave_actual: int = 0 # 0 = Transbordador, 1 = Cohete Ligero
var nave_configurada: Dictionary = {}

func _ready() -> void:
	llenar_listas()
	
	boton_cambiar.pressed.connect(_al_cambiar_nave)
	lista_motores.item_selected.connect(_al_cambiar_pieza)
	lista_combustible.item_selected.connect(_al_cambiar_pieza)
	lista_instrumentos.item_selected.connect(_al_cambiar_pieza)
	boton_confirmar.pressed.connect(_al_confirmar_nave)
	
	actualizar_vista()

func llenar_listas() -> void:
	lista_motores.clear()
	for motor in lista_motores_datos:
		if motor != null:
			lista_motores.add_item(motor.nombre)
			
	lista_combustible.clear()
	for tanque in lista_combustibles_datos:
		if tanque != null:
			lista_combustible.add_item(tanque.nombre)
			
	lista_instrumentos.clear()
	for inst in lista_instrumentos_datos:
		if inst != null:
			lista_instrumentos.add_item(inst.nombre)

func _al_cambiar_nave() -> void:
	nave_actual = 1 if nave_actual == 0 else 0
	actualizar_vista()

func _al_cambiar_pieza(_indice: int) -> void:
	recalcular_estadisticas()

func actualizar_vista() -> void:
	if nave_actual == 0:
		vista_nave.texture = img_transbordador
		label_nave.text = "Nave: Transbordador"
	else:
		vista_nave.texture = img_cohete
		label_nave.text = "Nave: Cohete Ligero"
	recalcular_estadisticas()

func recalcular_estadisticas() -> void:
	
	var nombre_nave: String = "Transbordador" if nave_actual == 0 else "Cohete Ligero"
	var masa_total: float = 500.0 if nave_actual == 0 else 300.0
	var costo_total: int = 1000 if nave_actual == 0 else 600
	
	var empuje: float = 0.0
	var combustible: float = 0.0
	var alcance: float = 0.0
	
	
	var idx_motor: int = lista_motores.selected
	if idx_motor >= 0 and idx_motor < lista_motores_datos.size() and lista_motores_datos[idx_motor] != null:
		var m: Componente = lista_motores_datos[idx_motor]
		masa_total += m.masa
		costo_total += m.costo
		empuje = m.capacidad
		
		
	var idx_comb: int = lista_combustible.selected
	if idx_comb >= 0 and idx_comb < lista_combustibles_datos.size() and lista_combustibles_datos[idx_comb] != null:
		var c: Componente = lista_combustibles_datos[idx_comb]
		masa_total += c.masa
		costo_total += c.costo
		combustible = c.capacidad
		
		
	var idx_inst: int = lista_instrumentos.selected
	if idx_inst >= 0 and idx_inst < lista_instrumentos_datos.size() and lista_instrumentos_datos[idx_inst] != null:
		var i: Componente = lista_instrumentos_datos[idx_inst]
		masa_total += i.masa
		costo_total += i.costo
		alcance = i.capacidad
		
		
	label_masa.text = "Masa Total: %.1f kg" % masa_total
	label_costo.text = "Costo Total: $%d" % costo_total
	label_capacidades.text = "Empuje: %.0f | Combustible: %.0f L | Alcance: %.0f km" % [empuje, combustible, alcance]
	
	
	nave_configurada = {
		"nave": nombre_nave,
		"masa": masa_total,
		"costo": costo_total,
		"empuje": empuje,
		"combustible": combustible,
		"alcance": alcance
	}

func _al_confirmar_nave() -> void:
	DatosNave.nombre_nave = nave_configurada["nave"]
	DatosNave.textura_nave = vista_nave.texture
	DatosNave.masa_total = nave_configurada["masa"]
	DatosNave.costo_total = nave_configurada["costo"]
	DatosNave.empuje = nave_configurada["empuje"]
	DatosNave.combustible = nave_configurada["combustible"]
	DatosNave.alcance = nave_configurada["alcance"]
	
	print("NAVE GUARDADA PARA MISIÓN")
	print(nave_configurada)
	boton_confirmar.text = "Nave Confirmada"
