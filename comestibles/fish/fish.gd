@icon("res://comestibles/fish/assets/fish.png")
class_name Fish
extends Comestible

func _ready():
	super()
	
	velocity *= getNewVel()
	

func rebotar(_c: KinematicCollision2D):
	super(_c)
	
	velocity = velocity.sign() * getNewVel()
	

func getNewVel() -> Vector2:
	var mX = randf_range(-speedMargen.x, +speedMargen.x)
	var mY = randf_range(-speedMargen.y, +speedMargen.y)
	return speed + Vector2(mX, mY)
	
