class_name AntojoDisplay
extends HBoxContainer

var img: Texture2D
@export var textureRect: TextureRect

var comerGoal := 1
var comidos := 0
@export var label: Label

var completo := false

func setData(_img: Texture2D, _cant: int):
	img = _img
	textureRect.texture = img
	
	comerGoal = _cant
	actualizarData(0)
	

func actualizarData(_cambio: int):
	comidos += _cambio
	
	if comidos < comerGoal:
		completo = false
		modulate = Color(1.0, 1.0, 1.0, 1.0)
	else:
		completo = true
		comidos = comerGoal
		modulate = Color(1.0, 1.0, 1.0, 0.5)
	
	label.text = str(comidos) + "/" + str(comerGoal)
	
