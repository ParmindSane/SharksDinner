class_name Nivel
extends Node2D

@export var credits: Credits

func _ready():
	get_tree().paused = false
	credits.visibility_changed.connect(creditsOcultado)
	

func _input(event):
	# Hacer pausa con ESC muestra los créditos
	if event.is_action_pressed("ui_cancel"):
		get_tree().paused = !get_tree().paused
		credits.visible = get_tree().paused
	

# Cerrar los créditos saca la pausa
func creditsOcultado():
	get_tree().paused = credits.visible
	
