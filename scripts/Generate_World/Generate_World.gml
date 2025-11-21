// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Generate_World(_name, _seed, _offset){
	global.save = JSON.load(_name + ".json")
	if(global.save != undefined && global.save != -1){
		rand = global.save.world_data;
		random_set_seed(global.save.seed)
	} else  {
		global.random_seed = _seed;
		
		shader_set(shdr_noise);
		shader_set_uniform_f(shader_get_uniform(shdr_noise, "u_resolution"), 1500.0)
		shader_set_uniform_f(shader_get_uniform(shdr_noise, "u_random"), _seed)
		shader_set_uniform_f(shader_get_uniform(shdr_noise, "u_scale"), 1.0)
		
		var _surface = surface_create(WORLD_W, WORLD_H)
		var _white_sheet = surface_create(WORLD_W, WORLD_H)
		
		surface_set_target(_white_sheet)
		draw_set_alpha(c_white);
		surface_reset_target();
		surface_set_target(_surface)
		
		draw_surface(_white_sheet,0,0)
		shader_set_uniform_f(shader_get_uniform(shdr_noise, "u_resolution"), 12)
		shader_set_uniform_f(shader_get_uniform(shdr_noise, "u_scale"), 0.02)
		
		gpu_set_blendmode(bm_subtract)
		draw_surface(_white_sheet,0,0)
		
		gpu_set_blendmode(bm_add)
		shader_set_uniform_f(shader_get_uniform(shdr_noise, "u_resolution"), 150)
		shader_set_uniform_f(shader_get_uniform(shdr_noise, "u_scale"), 0.08)
		draw_surface(_white_sheet,0,0)
		
		gpu_set_blendmode(bm_normal)
		shader_reset();
		surface_reset_target();
		surface_set_target(_white_sheet)
		//Left Rect
		var _shore_dist = 64;
		for(var l = 0; l < _shore_dist; l++){
			draw_rectangle_color(l,l,WORLD_W - l,WORLD_H - l,
			make_color_rgb(256 - l * (256/_shore_dist), 256 - l * (256/_shore_dist), 256 - l * (256/_shore_dist)), 
			make_color_rgb(256 - l * (256/_shore_dist), 256 - l * (256/_shore_dist), 256 - l * (256/_shore_dist)),
			make_color_rgb(256 - l * (256/_shore_dist), 256 - l * (256/_shore_dist), 256 - l * (256/_shore_dist)), 
			make_color_rgb(256 - l * (256/_shore_dist), 256 - l * (256/_shore_dist), 256 - l * (256/_shore_dist)), false);
		}
		surface_reset_target();
		surface_set_target(_surface)
		
		gpu_set_blendmode(bm_subtract)
		
		draw_set_alpha(0);
		draw_surface(_white_sheet,0,0)
		draw_set_alpha(1);
		
		gpu_set_blendmode(bm_normal)
		
		surface_reset_target();

		var buff1 = buffer_create(WORLD_W * WORLD_H * 4, buffer_fixed, 1);
		buffer_get_surface(buff1, _surface, 0);
		buffer_seek(buff1, buffer_seek_start, 0);
		
		rand = array_create(WORLD_H, array_create(WORLD_W, 0))
		
		for(var g = 0; g < array_length(rand); g++){ 
			var _temp = [];
			for(var h = 0; h < array_length(rand[0]); h++){
				_temp[h] = (color_get_red(surface_getpixel(_surface, h, g)));
				rand[g][h] = _temp[h]
			}
			variable_instance_set(self, "random_value_" + string(g),_temp);
		}
		
		for(var g = 1; g < array_length(rand) - 1; g++){ 
			var _temp = variable_instance_get(self, "random_value_" + string(g));
			var _temp_above = variable_instance_get(self, "random_value_" + string(g - 1));
			var _temp_below = variable_instance_get(self, "random_value_" + string(g + 1));
			for(var h = 1; h < array_length(rand[0]) - 1; h++){
				_temp[h] = Generate_Tile_Data(_temp[h], _temp, _temp_above, _temp_below, h, g)
			}
			variable_instance_set(self, "random_value_" + string(g),_temp);
		}
		
		var _save = {name: _name, seed: _seed, world_data: []};
		
		for(var g = 0; g < array_length(rand); g++){
			struct_set(_save,"world_data_" + string(g), variable_instance_get(self, "random_value_" + string(g)))
		}
		
		surface_save(_surface, "generated_map_" + string(_seed) + ".png")
		JSON.save(_save,_name + ".json")
		global.save = JSON.load(_name + ".json")
		surface_free(_surface);
		surface_free(_white_sheet);
	}
}