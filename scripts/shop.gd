extends Node2D

var slot_scene: PackedScene = preload("res://scenes/shop_item.tscn")
@onready var container: HBoxContainer = $ScrollContainer/HBoxContainer

func _ready() -> void:
	load_category("BG")

func load_category(target_type: String) -> void:
	for child in container.get_children():
		child.queue_free()

	$TotalScoreLabel.text = "Total score: " + str(Gamemanager.totalScore)

	for item: ShopItem in Gamemanager.catalog:
		if item == null: 
			continue

		if item.type != target_type:
			continue
		var slot = slot_scene.instantiate()
		container.add_child(slot)
		slot.setup(item)
		slot.purchase_requested.connect(_on_item_action)

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")

func _on_item_action(item: ShopItem) -> void:
	if item.isUnlocked:
		Gamemanager.equip_item(item)
	else:
		Gamemanager.buy_item(item)
	load_category(item.type)

func _on_bg_button_pressed() -> void:
	load_category("BG")

func _on_char_button_pressed() -> void:
	load_category("CHAR")

func _on_pipe_button_pressed() -> void:
	load_category("PIPE")
