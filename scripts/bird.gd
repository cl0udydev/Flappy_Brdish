extends CharacterBody2D

const gravity: float = 900.0
var jump_force: float = -300.0


func die():
	AudioPlayer.play_sound("die")
	Gamemanager.isGameOver = true
	set_physics_process(false)
	Gamemanager.end_game_session()

func change_texture() -> void:
	if velocity.y < 0:
		$BirdSprite.texture = Gamemanager.sprites["up"]
	else:
		$BirdSprite.texture = Gamemanager.sprites["down"]


func _physics_process(delta: float) -> void:
	change_texture()
	if get_tree().paused:
		return
		
	velocity.y += gravity * delta
	
	move_and_slide()
	
	if get_slide_collision_count() > 0:
		die()

func _unhandled_input(event):
	if event.is_action_pressed("jump") and get_tree().paused == false and not(Gamemanager.isGameOver):
		velocity.y = jump_force
		AudioPlayer.play_sound("jump")
	
	
	
	
	
	
