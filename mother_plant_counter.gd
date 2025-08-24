extends RichTextLabel

func _ready():
	GameState.motherPlantUpdate.connect(on_mother_plants_updated);
	text = "Mother Plants: " + str(GameState.motherPlantCount);
	
func on_mother_plants_updated(mother_plant_count: int):
	text = "Mother Plants: " + str(mother_plant_count);
