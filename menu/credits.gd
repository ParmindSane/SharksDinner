class_name Credits
extends CanvasLayer

# Hace funcionar los links del texto
func _on_label_meta_clicked(_meta):
	OS.shell_open(str(_meta))

# Pulsar el botón cierra el popup
func _on_button_pressed():
	hide()
