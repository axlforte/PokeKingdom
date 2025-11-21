function ComponentPlayerMove() : ComponentBase() constructor {
	self.add_tags("player");
	self.dir = 1;
	self.debug = global.debug;
	
	self.timer = 0;
		
	self.on_register = function() {
		self.subscribe("components_update", function() {
			self.input = self.parent.find("input") ?? new ComponentInputBase();
		});
	}
	
	// Initialization
	self.init = function() {
	}
	
	// handles interaction, block placement, etc. does not handle movement
	self.step = function() {
		
	}
	
	self.draw = function(){
		
	}
	
	self.draw_gui = function() {
		
	}
}