extends CanvasLayer


func _process(_delta: float) -> void:
	if Gamemanager.isGameOver:
		%GameOverMenu.visible = true

func _on_texture_button_pressed() -> void:
	get_tree().reload_current_scene()
	Gamemanager.isGameOver = false
	Gamemanager.end_game_session()
