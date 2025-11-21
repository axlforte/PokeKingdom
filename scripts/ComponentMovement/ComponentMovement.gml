function ComponentMovement() : ComponentBase() constructor{
	self.on_register = function() {
		self.subscribe("components_update", function() {
			self.input = self.parent.find("input") ?? new ComponentInputBase();
		});
	}
	
	self.world_x = WORLD_W / 2;
	self.world_y = WORLD_W / 2;
	self.sub_pixels = new Vec2(0,0)
	self.pixel_move_speed = 0.75;
	self.moving = false;
	self.mdir = new Vec2(0,0);
	
	self.step = function(){
		var _vdir = self.input.get_input("down") - self.input.get_input("up");
		var _hdir = self.input.get_input("right") - self.input.get_input("left");
		
		if(_vdir != 0 || _hdir != 0) && !moving{
			moving = true;
			mdir = new Vec2(_hdir, _vdir);
		}
		
		if(moving){
			self.sub_pixels = new Vec2(self.sub_pixels.x + mdir.x * pixel_move_speed, 
										self.sub_pixels.y + mdir.y * pixel_move_speed,);
		
			self.world_x += floor(abs(self.sub_pixels.x / 16)) * mdir.x;
			self.world_y += floor(abs(self.sub_pixels.y / 16)) * mdir.y;
		
			if(self.sub_pixels.x > 16 || self.sub_pixels.x < -16 || self.sub_pixels.y > 16 || self.sub_pixels.y < -16 ){
				moving = false;
				self.sub_pixels = new Vec2(0,0)
			}
		}
	}
	
	self.draw = function(){
		if(self.input.get_input("up"))   { draw_circle(32,32,8,false) } else { draw_circle(32,32,4,false) }
		if(self.input.get_input("down")) { draw_circle(32,64,8,false) } else { draw_circle(32,64,4,false) }
		if(self.input.get_input("left")) { draw_circle(16,48,8,false) } else { draw_circle(16,48,4,false) }
		if(self.input.get_input("right")){ draw_circle(48,48,8,false) } else { draw_circle(48,48,4,false) }
	}
}