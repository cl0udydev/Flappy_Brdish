extends Node

@onready var SFXPlayer = $SoundStreamPlayer
@onready var ScoreUpPlayer = $ScoreUpStreamPlayer
@onready var MusicPlayer = $MusicStreamPlayer

@onready var isMusicAudibly = true
@onready var isSFXAudibly = true

var music: Dictionary = {
	"main" = preload("res://assets/sounds/main_song.ogg"),
	"main2" = preload("res://assets/sounds/artem2.ogg"),
}
var sounds: Dictionary = {
	"jump": preload("res://assets/sounds/sfx_wing.mp3"),
	"die": preload("res://assets/sounds/sfx_die.mp3"),
	"score_up": preload("res://assets/sounds/sfx_point.mp3"),
}
func _ready() -> void:
	MusicPlayer.stream = music["main2"]
	MusicPlayer.play()
	
func play_sound(sound: String) -> void:
	if sounds.has(sound):
		SFXPlayer.stream = sounds[sound]
		SFXPlayer.play()
		
func play_score_up() -> void:
	ScoreUpPlayer.stream = sounds["score_up"]
	ScoreUpPlayer.play()
