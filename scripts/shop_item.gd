extends PanelContainer

class_name ShopSlot

signal purchase_requested(item: ShopItem)
var current_item: ShopItem

@onready var item_icon: TextureRect = %TextureRect
@onready var item_name: Label = %ItemName
@onready var item_cost: Label = %ItemCost
@onready var buy_button: Button = %BuyButton

func setup(item: ShopItem) -> void:
	current_item = item
	item_icon.texture = item.texture_preview
	item_name.text = item.name
	item_cost.text = str(item.cost)
	if item.isEquipped:
		buy_button.text = "Equipped"
		Gamemanager.update_all_backgrounds()
		buy_button.disabled = true
	elif item.isUnlocked:
		buy_button.text = "Choose"
		buy_button.disabled = false
	else:
		buy_button.text = "Buy"
		buy_button.disabled = false
		

func _on_buy_button_pressed() -> void:
	purchase_requested.emit(current_item)
