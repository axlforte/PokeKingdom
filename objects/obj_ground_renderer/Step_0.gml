if(keyboard_check_pressed(ord("P"))){
	var _surf = surface_create(WORLD_W,WORLD_H)
	surface_set_target(_surf);
	
	array_foreach(rand,function(_item, _index){
		index = _index
		array_foreach(_item,function(_item2, _index2){
			draw_sprite(spr_tiles,rand[index][_index2],index, _index2);
		})
	})
			
	surface_reset_target();
	surface_save(_surf, "world_map_" + string(global.save.seed) + ".png")
	
	surface_free(_surf)
}