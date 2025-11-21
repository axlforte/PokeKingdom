function ComponentRenderer() : ComponentBase() constructor{
	self.sprite = spr_test_pokemon;
	self.world = instance_nearest(0,0,obj_ground_renderer);
	
	self.on_register = function() {
		self.subscribe("components_update", function() {
			self.movement = get(ComponentMovement) ?? new ComponentMovement();
		});
	}
	
	self.draw = function(){
		var _x = 0;
		_x += self.movement.world_x * 16 + self.movement.sub_pixels.x + GAME_W / 2;
		_x -= world.position.x * 16 + world.pixelOffset.x;
		
		var _y = 0;
		_y += self.movement.world_y * 16 + self.movement.sub_pixels.y + GAME_H / 2 - 11;
		_y -= world.position.y * 16 + world.pixelOffset.y;
		
		draw_sprite(self.sprite, 0, _x, _y)
	}
}