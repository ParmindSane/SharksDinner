class_name Comestible
extends CharacterBody2D

@export var speed: Vector2
@export var speedMargen: Vector2
var dirInicial: Vector2

@export var damage := 0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var icon: Texture2D

var areasMordibles: Array[AreaMordible]
@onready var areaFisica: CollisionShape2D = $CollisionShape2D

@onready var A = Auxiliar.new()
func _ready():
	# Junta las señales de cada zona mordible (por si tiene varias)
	for a in get_children():
		if a.is_in_group("areaMordible"):
			a.s_enBocado.connect(enBoca)
			a.s_mordido.connect(mordido)
	
	# Arranca mirando izquierda/derecha al azar
	dirInicial = A.getRandomDir()
	velocity = dirInicial
	if dirInicial.x < 0:
		scale.x *= -1
	
	# Hace un fundido para disimular que aparece de la nada
	modulate.a = 0
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 1, 0.5)
	

# Hacer cosas físicas
func _physics_process(_delta):
	# Mover
	var col := move_and_collide(velocity * _delta)
	
	# Reaccionar si choca contra algo
	if col:
		choque(col)
	

# Cuando choca contra algo
signal s_choque(_refe: Comestible)
func choque(_c: KinematicCollision2D):
	s_choque.emit(self)
	rebotar(_c)
	

# Calcular el rebote
signal s_rebotar(_refe: Comestible)
func rebotar(_c: KinematicCollision2D):
	s_rebotar.emit(self)
	
	# Mantiene la velocidad pero le cambia el signo si corresponde
	var n = _c.get_normal()
	var dir = sign(velocity.bounce(n))
	var pDir = sign(velocity)
	velocity = abs(velocity) * dir
	
	# Si rebota en horizontal, se voltea
	if dir.x != pDir.x:
		scale.x *= -1
	

# Avisa si está en la boca del tiburón
signal s_enBoca(_refe: Comestible)
func enBoca():
	s_enBoca.emit(self)
	
	# Si es venenoso, le aplica veneno al tiburón
	if damage > 0:
		get_tree().get_first_node_in_group("Shark").vomitar(self)
		morir()
	

# Si lo muerden, se muere
signal s_mordido(_refe: Comestible)
func mordido():
	s_mordido.emit(self)
	morir()
	

# Morisionar
signal s_morir(_refe: Comestible)
func morir():
	s_morir.emit(self)
	queue_free()
	
