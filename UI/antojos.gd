class_name Antojos
extends Container

@export var antojos: Array[Antojo]

var antojoRef = preload("res://UI/antojoDisplay.tscn")
var antojosNodes: Array[AntojoDisplay]

@export_group("Pointers")
@export var hBox: HBoxContainer

func _ready():
	# Generar la interfaz de antojos
	for a in antojos:
		# Toma el iconito de cada pez
		var spawnerRef: Spawner = get_node(a.spawner)
		var pez: Comestible = spawnerRef.spawneable.instantiate()
		var icon = pez.icon
		
		# Crea un nuevo antojo por cada pez, indicando la cantidad requerida
		var nuevoAntojo: AntojoDisplay = antojoRef.instantiate()
		nuevoAntojo.setData(icon, a.cantidad)
		antojosNodes.push_back(nuevoAntojo)
		hBox.add_child(nuevoAntojo)
		
		# Busca todos los spawners de este tipo de pez
		# para contabilizar cuando se come uno
		var spawners = get_tree().get_nodes_in_group("spawners").filter(func(_s:Spawner): return _s.spawneable == spawnerRef.spawneable)
		for s in spawners:
			s.s_pezMuerto.connect(antojoComido.bind(nuevoAntojo))
	
	# El jugador le avisa si se come algo feo
	get_tree().get_first_node_in_group("Shark").s_vomitar.connect(vomitar)
	

# Cuando se come un pez de antojo
func antojoComido(_refe: Comestible, _display: AntojoDisplay):
	# Se suma un punto en su indicador
	_display.actualizarData(+1)
	
	# Si todos los antojos se completan, termina el nivel
	var antojosCompletos = antojosNodes.filter(func (_a: AntojoDisplay): return _a.completo)
	if antojosCompletos.size() == antojosNodes.size():
		get_tree().change_scene_to_file("res://menu/nivel_completado.tscn")
	

# Cuando se come un pez venenoso...
func vomitar(_refe: Comestible):
	# Por cada punto de daño que hace el veneno...
	for i in range(_refe.damage):
		# Si tenés algo para vomitar...
		var antojosVomitables = antojosNodes.filter(func (_a: AntojoDisplay): return _a.comidos > 0)
		if antojosVomitables.is_empty():
			break
		
		# Le resta puntos a un antojo al azar
		antojosVomitables.pick_random().actualizarData(-1)
	
