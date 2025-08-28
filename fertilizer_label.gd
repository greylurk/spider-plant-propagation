extends RichTextLabel

func _ready():
	GameState.fertilize.connect(fertilizer_update)
	text = str(GameState.fertilizerCount)
	
func fertilizer_update(fertilizer):
	text = str(fertilizer)
