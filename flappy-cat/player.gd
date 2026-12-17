extends Node2D

var time = 0
var pos = 200
var playing = false
var score = 0
var highscore = 0


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("lc") and playing == true:
		pos = position.y
		time = 0
		$meow.play()


func _physics_process(_delta: float) -> void:
	if playing == true:
		$player.visible = true
		position.y = time**1.7 - 12*time + pos
		time += 1
		if position.y < 20 or position.y > 620:
			$explode.explode()
			death()
	if $explode.frame == 6:
		$player.visible = false
	if score > highscore:
		highscore = score


func death():
	playing = false
	$"../Play/Highscore".text = "Score: "+str(score)+"
	Highscore: "+str(highscore)
