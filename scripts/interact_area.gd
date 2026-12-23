extends Area3D
class_name InteractArea

signal triggered()

func trigger() -> void:
	triggered.emit()
