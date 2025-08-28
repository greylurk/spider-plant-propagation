extends RichTextLabel

func _ready():
	GameState.moneyUpdate.connect(on_money_update);
	text=str(GameState.money);
	
func on_money_update(money: int):
	text=str(money);
