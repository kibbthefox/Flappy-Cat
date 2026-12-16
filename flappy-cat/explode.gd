extends AnimatedSprite2D


func explode():
	self.visible = true
	play("default")
	$"../audio".play()
	

func _on_animation_finished() -> void:
	self.visible = false
	#menu()
