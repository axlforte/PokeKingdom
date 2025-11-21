#macro WATER_LEVEL 64
#macro ROCK_LEVEL 192
#macro ROUGH_GROUND_ROCK_OFFSET 4

function Generate_Tile_Data(_tile, _row, _above_row , _below_row, _x, _y){
	var _ret = 0;
	
	if(_tile < WATER_LEVEL){
		_ret = 6;
		if(is_array(_above_row) && _x > 0 && _x < WORLD_W  -1){
			//log(_above_row[_x])
			if(_above_row[_x] > WATER_LEVEL){
				_ret = 3;
				//log("e")
			}
		}
	}
		
	if(_tile > ROCK_LEVEL - ROUGH_GROUND_ROCK_OFFSET)
		_ret = 12;
		
	if(_tile > ROCK_LEVEL)
		_ret = 31;
		
	//not doing tile shit for a minute
	
	return _ret;
}

function Generate_Trees(_tile, _row, _above_row , _below_row, _x, _y){
	
}