extends Node

var spiderlingCount : int = 1;
var spiderPlantCount : int = 0;
var motherPlantCount : int = 0;
var fertilizerCount: int = 0;
var money : int = 0;

signal spiderlingsUpdate( spiderling_count:int )
signal motherPlantUpdate( mother_plant_count:int )
signal spiderPlantUpdate( spider_plant_count:int )
signal debug(update:String)
signal fertilize(fertilizerCount:int)
signal moneyUpdate(money:int)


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
	motherPlantCount -=1;
	spiderPlantCount +=1;
	spiderlingCount += 3;
	spiderlingsUpdate.emit(spiderlingCount);
	spiderPlantUpdate.emit(spiderPlantCount);
	motherPlantUpdate.emit(motherPlantCount);

func fertilizeSpiderling():
	if( fertilizerCount > 0 ):
		fertilizerCount -= 1
		GrowSpiderling()
		fertilize.emit(fertilizerCount)
	
func fertilizeSpiderPlant():
	if(fertilizerCount > 0):
		fertilizerCount -= 1
		GrowSpiderPlant()
		fertilize.emit(fertilizerCount)

func Trade1():
	if(spiderlingCount > 0):
		spiderlingCount -= 1
		spiderlingsUpdate.emit(spiderlingCount)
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

	
