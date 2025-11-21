function GuiWorldCreationMenu() : GuiContainer() constructor {	
	self
		.setAutoWidth(true)
		.setAutoHeight(true)
		.setAlignItems("start")
		.setAlignSelf("end")
		.setPaddingSize(16)
	
	mainContainer = new GuiContainer();
    mainContainer
        .setAutoWidth(true)
        .setAutoHeight(true)
		.setFlexDirection("column")
        .setJustifyContent("center")
        .setAlignItems("center")
        .setPaddingSize(16)
		.setGap(8)
	
	SeedPort = new GuiTextInput()
	SeedPort.setSize(200, 32);
	SeedPort.setValue(string(((current_second + current_minute + current_hour) * 317) mod 1234567));
		
	NamePort = new GuiTextInput()
	NamePort.setSize(200, 32);
	NamePort.setValue("New World" + SeedPort.getValue());
	
	buttonCreate = new GuiButton(160, 32, "Create World");
	buttonCreate.addEventListener("click", function() { 
		self.setEnabled(false);
		global.game = new GameOffline();
		global.seed = real(SeedPort.getValue());
		global.world_name = NamePort.getValue();
		parent.startGame(WorldMap);
	});
	
	mainContainer.addChild(["World Name",NamePort,"Seed",SeedPort, buttonCreate]);
	addChild(mainContainer);
}