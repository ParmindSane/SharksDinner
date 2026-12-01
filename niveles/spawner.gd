class_name Spawner
extends CollisionShape2D

@export var spawneable: PackedScene
@export var maxCantidad: int = 1

@onready var R := RandomNumberGenerator.new()

func _process(delta):
	# Si no llegó al máximo, sigue spawneando
	if get_children().size() < maxCantidad:
		var s: Comestible = spawneable.instantiate()
		s.s_morir.connect(pezMuerto)
		add_child(s)
		
		# Aparece en un lugar al azar dentro del área
		var aTam = shape.get_rect().size/2
		var sTam = s.areaFisica.shape.get_rect().size/2
		var rx = R.randf_range(-aTam.x+sTam.x, aTam.x-sTam.x)
		var ry = R.randf_range(-aTam.y+sTam.y, aTam.y-sTam.y)
		s.position = Vector2(rx, ry)
	

# Avisa cuando se comió un pez de este spawner
signal s_pezMuerto(_refe: Comestible)
func pezMuerto(_refe: Comestible):
	s_pezMuerto.emit(_refe)
	
