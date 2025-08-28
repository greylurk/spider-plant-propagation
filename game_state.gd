extends Node

var spiderlingCount : int = 1;
var spiderPlantCount : int = 0;
var motherPlantCount : int = 0;
var fertilizerCount: int = 100;
var money : int = 0;
var totalPlants : int = 1;

signal spiderlingsUpdate( spiderling_count:int )
signal motherPlantUpdate( mother_plant_count:int )
signal spiderPlantUpdate( spider_plant_count:int )
signal fertilize(fertilizerCount:int)
signal moneyUpdate(money:int)
signal totalUpdate


func GrowSpiderling(): 
	spiderlingCount-=1;
	spiderPlantCount+=1;
	spiderlingsUpdate.emit(spiderlingCount);
	spiderPlantUpdate.emit(spiderPlantCount);

func GrowSpiderPlant():
	spiderPlantCount-=1
	motherPlantCount+=1
	spiderPlantUpdate.emit(spiderPlantCount);
	motherPlantUpdate.emit(motherPlantCount);

func harvestFromMother():
	if(motherPlantCount > 0):
		motherPlantCount -=1;
		spiderlingCount += 3;
		totalPlants += 2;
		spiderlingsUpdate.emit(spiderlingCount);
		motherPlantUpdate.emit(motherPlantCount);
		totalUpdate.emit(totalPlants);

func fertilizeSpiderling():
	if( fertilizerCount > 0 and spiderlingCount > 0):
		fertilizerCount -= 1
		GrowSpiderling()
		fertilize.emit(fertilizerCount)
	
func fertilizeSpiderPlant():
	if(fertilizerCount > 0 and spiderPlantCount > 0):
		fertilizerCount -= 1
		GrowSpiderPlant()
		fertilize.emit(fertilizerCount)

func Trade1():
	if(spiderlingCount > 1):
		spiderlingCount -= 1
		totalPlants -=1
		spiderlingsUpdate.emit(spiderlingCount)
		totalUpdate.emit(totalPlants)
		money += 5
		moneyUpdate.emit(money)
		
func Trade2():
	if(money >= 10):
		money-=10
		moneyUpdate.emit(money)
		fertilizerCount+=1
		fertilize.emit(fertilizerCount)

func _physics_process(delta):
	var random1 = randi_range(1,120)
	var random2 = randi_range(1,120)
	
	if(random1 == 1 and spiderPlantCount > 0):
		GrowSpiderPlant()
	if(random2 == 1 and spiderlingCount > 0):
		GrowSpiderling()

	
