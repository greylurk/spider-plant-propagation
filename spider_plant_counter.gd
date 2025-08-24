extends RichTextLabel

func _ready():
	GameState.spiderPlantUpdate.connect(on_spiderPlants_updated);
	text = "Spider Plants: " + str(GameState.spiderPlantCount);
	
func on_spiderPlants_updated(spiderplant_count: int):
	text = "Spider Plants: " + str(spiderplant_count);
