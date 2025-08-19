@tool
extends EditorScript

func _run() -> void:
	var loc1: Vector2 = Vector2(100,200)
	var loc2: Vector2 = Vector2(50,100)
	
	print("> ", loc1.y > loc2.y)
	
