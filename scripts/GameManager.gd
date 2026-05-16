extends Node

var score: int = 0:
	set(value):
		score = value
		if score > bestScore:
			bestScore = score
			save_game()
			
var totalScore: int
var isGameOver: bool = false
var spawnSpeed: float = 1.5
var bestScore: int
var isOptionsOpened: bool = false

var sprites: Dictionary = {}
var pipe_sprite: Texture2D

@export var catalog: Array[ShopItem]
@export var options_scene: PackedScene

func buy_item(item: ShopItem):
	if totalScore >= item.cost:
		totalScore -= item.cost
		item.isUnlocked = true
		update_all()
		save_game()

func equip_item(new_item: ShopItem) -> void:
	for item: ShopItem in catalog:
		if item == null: continue
		if item.type == new_item.type:
			item.isEquipped = false
	new_item.isEquipped = true
	update_all()
	save_game()

func _notification(what: int) -> void:
	if (what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_APPLICATION_PAUSED):
		if get_tree().current_scene and get_tree().current_scene.name == "main":
			Gamemanager.isOptionsOpened = true
			get_tree().paused = true
			var options = options_scene.instantiate()
			get_tree().current_scene.add_child(options)

func _ready() -> void:
	var cfg = ConfigFile.new()
	var error = cfg.load("user://savegame.cfg")
	if error == OK:
		bestScore = cfg.get_value("STATISTICS", "highscore", 0)
		totalScore = cfg.get_value("STATISTICS", "totalscore", 0)
		for item: ShopItem in catalog:
			item.isUnlocked = cfg.get_value(item.name, "unlocked", false)
			item.isEquipped = cfg.get_value(item.name, "equipped", false)
	else:
		totalScore = 0
		bestScore = 0
		for item: ShopItem in catalog:
			if item == null: continue
			if item.name == "day_bg" or item.name == "Brdish" or item.name == "Pipe":
				item.isUnlocked = true
				item.isEquipped = true
				
	get_tree().node_added.connect(_on_node_added)
	save_game()
	update_all.call_deferred() 

func save_game() -> void:
	var config = ConfigFile.new()
	config.set_value("STATISTICS", "highscore", bestScore)
	config.set_value("STATISTICS", "totalscore", totalScore)
	for item: ShopItem in catalog:
		config.set_value(item.name, "unlocked", item.isUnlocked)
		config.set_value(item.name, "equipped", item.isEquipped)
	config.save("user://savegame.cfg")

func end_game_session() -> void:
	totalScore += score
	save_game()
	score = 0

func update_all() -> void:
	update_all_backgrounds()
	update_skin()
	update_pipes()
	
func update_all_backgrounds() -> void:
	var active_bg: ShopItem = null
	for item: ShopItem in catalog:
		if item and item.isEquipped and item.type == "BG": 
			active_bg = item
			break

	if active_bg and active_bg.texture:
		for bg_sprite: Sprite2D in get_tree().get_nodes_in_group("bg"):
			bg_sprite.texture = active_bg.texture

func update_skin() -> void:
	var active_skin: ShopItem = null
	for item: ShopItem in catalog:
		if item and item.isEquipped and item.type == "CHAR":
			active_skin = item
			break
	
	if active_skin and active_skin.texture and active_skin.texture2:
		sprites["up"] = active_skin.texture
		sprites["down"] = active_skin.texture2

func update_pipes() -> void:
	var active_pipe: ShopItem = null
	for item: ShopItem in catalog:
		if item and item.isEquipped and item.type == "PIPE":
			active_pipe = item
			break
			
	if active_pipe and active_pipe.texture:
		pipe_sprite = active_pipe.texture

func _on_node_added(node: Node) -> void:
	if node.is_in_group("bg"):
		update_all()
