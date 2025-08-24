extends RichTextLabel

func _ready() -> void:
	GameState.debug.connect(updateDebug)
	
func updateDebug(debugString):
	text = debugString
