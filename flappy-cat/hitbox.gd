extends Area2D


func _on_body_entered(body: Node2D) -> void:
	print("hi")
	if body is Node2D:
		$"..".death()
		$"../explode".explode()
		print("touch")
