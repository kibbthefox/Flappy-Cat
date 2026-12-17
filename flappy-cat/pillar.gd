extends Node2D

const pillar = preload("res://pillar.tscn")
var clonebool = false
var time = 100
var pos = position.y
var scorehelp = 0


func _physics_process(_delta: float) -> void:
	if $"../player".playing == true:
		if self.name != "pillar":
			position.x -= 4
			if position.x < -200:
				self.queue_free()
			if is_in_group("move"):
				time += 1
				if time > 89:
					time = 0
				position.y = pos + 20 * sin(time * PI / 45)
		else:
			time += 1
			if time > 100:
				clone()
				time = 0
	else:
		time = 100
	if position.x < -45.0 and scorehelp == 0:
		$"../player".score += 1
		scorehelp = 1


func clone():
	var copy = pillar.instantiate()
	copy.add_to_group("clone")
	get_parent().add_child(copy)
	copy.position = Vector2(1250,randi_range(-216,156))
	var moving = randi_range(0,4)
	pos = position.y
	if moving == 4:
		print("move")
		copy.add_to_group("move")
