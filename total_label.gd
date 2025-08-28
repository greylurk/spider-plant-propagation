extends RichTextLabel

func _ready():
	GameState.totalUpdate.connect(totalPlantUpdate)
	text = str(GameState.totalPlants)
	
func totalPlantUpdate(totalPlants):
	text = str(GameState.totalPlants)
