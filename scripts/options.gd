extends CanvasLayer

const SpriteDict: Dictionary = {
	"music_on": preload("res://assets/sprites/song-on-button.png"),
	"music_off": preload("res://assets/sprites/song-off-button.png"),
	"sfx_on": preload("res://assets/sprites/sfx-on-button.png"),
	"sfx_off": preload("res://assets/sprites/sfx-off-button.png"),
}

func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
	Gamemanager.end_game_session()
	Gamemanager.isGameOver = false
	Gamemanager.isOptionsOpened = false

func _on_unpause_button_pressed() -> void:
	var buttons = get_tree().get_nodes_in_group("buttons")
	for button in buttons:
		button.visible = true
	Gamemanager.isOptionsOpened = false
	get_tree().paused = false
	$".".queue_free()

func _on_back_button_pressed() -> void:
	Gamemanager.isOptionsOpened = false
	Gamemanager.isGameOver = false
	get_tree().paused = false
	Gamemanager.end_game_session()
	get_tree().change_scene_to_file("res://scenes/menu.tscn")

func _process(_delta: float) -> void:
	if AudioPlayer.isMusicAudibly:
		$PanelContainer/MarginContainer/HBoxContainer/SongButton.texture_normal = SpriteDict["music_on"]
	else:
		$PanelContainer/MarginContainer/HBoxContainer/SongButton.texture_normal = SpriteDict["music_off"]
		
	if AudioPlayer.isSFXAudibly:
		$PanelContainer/MarginContainer/HBoxContainer/SFXButton.texture_normal = SpriteDict["sfx_on"]
	else:
		$PanelContainer/MarginContainer/HBoxContainer/SFXButton.texture_normal = SpriteDict["sfx_off"]
		
func _on_song_button_pressed() -> void:
	if AudioPlayer.isMusicAudibly:
		AudioPlayer.isMusicAudibly = false
		AudioPlayer.MusicPlayer.volume_db = -100
	else:
		AudioPlayer.isMusicAudibly = true
		AudioPlayer.MusicPlayer.volume_db = -20

func _on_sfx_button_pressed() -> void:
	if AudioPlayer.isSFXAudibly:
		AudioPlayer.isSFXAudibly = false
		AudioPlayer.SFXPlayer.volume_db = -100
		AudioPlayer.ScoreUpPlayer.volume_db = -100
	else:
		AudioPlayer.isSFXAudibly = true
		AudioPlayer.SFXPlayer.volume_db = -20
		AudioPlayer.ScoreUpPlayer.volume_db = -20
