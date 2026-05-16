extends CanvasLayer


func _process(_delta: float) -> void:
	$MarginContainer/VBoxContainer/ScoreLabel.text = "Score: " + str(Gamemanager.score)
	$MarginContainer/VBoxContainer/BestScoreLabel.text = "Best score: " + str(Gamemanager.bestScore)
	$MarginContainer/VBoxContainer/TotalScoreLabel.text = "Total score: " + str(Gamemanager.totalScore)

func _on_pause_button_pressed() -> void:
	if Gamemanager.isOptionsOpened:
		return
	Gamemanager.isOptionsOpened = true
	get_tree().paused = true
	var options = Gamemanager.options_scene.instantiate()
	get_tree().current_scene.add_child(options)
