extends Node2D

var time = 0
var pos = 200
var playing = true


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("lc"):
		pos = position.y
		time = 0


func _physics_process(_delta: float) -> void:
	if playing == true:
		self.visible = true
		position.y = time**1.7 - 12*time + pos
		time += 1
		if position.y < 20 or position.y > 620:
			$explode.explode()
			death()
	if $explode.frame == 6:
		$player.visible = false


func death():
	playing = false
