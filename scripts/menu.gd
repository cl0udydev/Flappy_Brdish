extends Node2D

@export var options_scene: PackedScene

func _ready() -> void:
	Gamemanager.update_all()

func _process(_delta: float) -> void:
	$BestScoreLabel.text = "Best score: " + str(Gamemanager.bestScore)
	
func _on_button_play_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_button_exit_pressed() -> void:
	get_tree().quit()

func _on_reset_button_pressed() -> void:
	Gamemanager.bestScore = 0

func _on_info_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game_info.tscn")

func _on_shop_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/shop.tscn")

func _on_options_button_pressed() -> void:
	if Gamemanager.isOptionsOpened:
		return
	var options = options_scene.instantiate()
	get_tree().current_scene.add_child(options)
	var buttons = get_tree().get_nodes_in_group("buttons")
	for button in buttons:
		button.visible = false
	Gamemanager.isOptionsOpened = true
	get_tree().paused = true
	
