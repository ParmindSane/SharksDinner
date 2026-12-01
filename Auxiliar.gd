class_name Auxiliar
extends Node

# Convertir N de la escala a1->a2 en su valor en la escala b1->b2
func map(n: float, a1: float, a2: float, b1: float, b2: float) -> float:
	return b1 + (n - a1) * (b2 - b1) / (a2 - a1)
	

# Generar un vector de signos random
func getRandomDir() -> Vector2:
	var dir = [-1, +1]
	return Vector2(dir.pick_random(), dir.pick_random())
	
