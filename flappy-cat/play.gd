extends Button


func _on_pressed() -> void:
	$"../player".score = 0
	visible = false
	$"../player".pos = 200
	$"../player".position.y = 200
	$"../player".time = 0
	$"../player".playing = true
