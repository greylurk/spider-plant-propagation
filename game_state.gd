extends Node

var spiderlingCount : int = 0;
var spiderPlantCount : int = 0;
var motherPlantCount : int = 0;

signal spiderlingsUpdate( spiderling_count )
signal motherPlantUpdate( mother_plant_count )
signal spiderPlantUpdate( spider_plant_count )

func addSpiderling(): 
	spiderlingCount+=1;
	spiderlingsUpdate.emit(spiderlingCount);

func harvestFromMother():
	motherPlantCount -=1;
	spiderPlantCount +=1;
	spiderlingCount += 3;
	spiderlingsUpdate.emit(spiderlingCount);
	spiderPlantUpdate.emit(spiderPlantCount);
	motherPlantUpdate.emit(motherPlantCount);
	

	
