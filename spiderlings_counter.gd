extends RichTextLabel

func _ready():
	GameState.spiderlingsUpdate.connect(on_spiderlings_updated);
	text = "Spiderlings: " + str(GameState.spiderlingCount);
	
func on_spiderlings_updated(spiderling_count: int):
	text = "Spiderlings: " + str(spiderling_count);
