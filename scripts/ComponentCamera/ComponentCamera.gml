function ComponentCamera() : ComponentBase() constructor {
    self.x = 0;
    self.y = 0;
    self.width = GAME_W;
    self.height = GAME_H;
	
	self.step = function(){
		
		var _movement = get(ComponentMovement);
		
		self.x = _movement.world_x * 16 + _movement.sub_pixels.x;
		self.y = _movement.world_y * 16 + _movement.sub_pixels.y;
		
		with(obj_ground_renderer){
			self.position = new Vec2(floor(other.x / 16),floor(other.y / 16))
			self.pixelOffset = new Vec2(other.x mod 16, other.y mod 16);
		}
	}
}