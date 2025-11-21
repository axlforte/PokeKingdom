offset = new Vec2(0,0)
Generate_World(global.world_name, global.seed, offset)

pixelOffset = new Vec2(0,0)
position = variable_clone(offset)

var _saev = global.save;
var _temp_rand = [];

for(var g = 1; g < WORLD_H - 1; g++){
	 _temp_rand[g - 1] = struct_get(_saev, "world_data_" + string(g));
}

rand = _temp_rand;