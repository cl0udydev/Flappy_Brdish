extends Node2D

var speed: float = 200.0
func _ready() -> void:
	$BottomPipe/Sprite2D.texture = Gamemanager.pipe_sprite
	$TopPipe/Sprite2D.texture = Gamemanager.pipe_sprite

func _physics_process(_delta) -> void:	
	if Gamemanager.isGameOver:
		return
	if Gamemanager.score > 20 and Gamemanager.score < 40:
		speed = 225.0
		Gamemanager.spawnSpeed = 1
	elif Gamemanager.score >= 40:
		speed = 250.0
	else: 
		speed = 200.0
		Gamemanager.spawnSpeed = 1.5
	position.x -= speed * _delta
	

func _pipe_screen_exited() -> void:
	queue_free()
	
func _on_score_area_body_entered(_body: Node2D) -> void:
	AudioPlayer.play_score_up()
	Gamemanager.score += 1
