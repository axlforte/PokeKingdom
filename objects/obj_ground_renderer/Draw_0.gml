for(var screen_width = 0; screen_width < GAME_W / 16 + 1; screen_width++){
	for(var screen_height = 0; screen_height < GAME_H / 16 + 1; screen_height++){
		draw_sprite(spr_tiles,rand[screen_width + position.x][screen_height + position.y],
			screen_width * 16 - pixelOffset.x,screen_height * 16 - pixelOffset.y)
	}
}

/*array_foreach(rand,function(_item, _index){
	index = _index
	array_foreach(_item,function(_item2, _index2){
		//draw_point_color(index, _index2, make_color_rgb(rand[index][_index2],0,0))
		draw_sprite(spr_tiles,ra - nd[index][_index2],index, _index2);
	})
})*/

draw_string(string(position), 2, 2)