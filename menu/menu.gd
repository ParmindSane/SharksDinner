class_name Menu
extends Node2D

@export var buttPlay: BaseButton
@export var buttSalir: BaseButton

@export var buttCred: BaseButton
@export var credits: Credits

func _ready():
	buttPlay.pressed.connect(func(): get_tree().change_scene_to_file("res://niveles/nivel.tscn"))
	buttSalir.pressed.connect(func(): get_tree().quit())
	
	buttCred.pressed.connect(func(): credits.show())
	
