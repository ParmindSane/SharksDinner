class_name NivelCompletado
extends Node2D

@export var buttPlay: BaseButton
@export var buttSalir: BaseButton

func _ready():
	buttPlay.pressed.connect(func(): get_tree().change_scene_to_file("res://niveles/nivel.tscn"))
	buttSalir.pressed.connect(func(): get_tree().change_scene_to_file("res://menu/menu.tscn"))
	
