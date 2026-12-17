extends AnimatedSprite2D


func explode():
	visible = true
	play("default")
	$"../audio".play()
	

func _on_animation_finished() -> void:
	visible = false
	get_tree().call_group("clone", "queue_free")
	$"../../Play".visible = true
