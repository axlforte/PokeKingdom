function GuiSelectWorldMenu() : GuiContainer() constructor {	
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
		
	buttonStart = new GuiButton(160, 32, "Create New World");
	buttonStart.addEventListener("click", function() { 
		self.setEnabled(false);
		parent.WorldCreationContainer.setEnabled(true);
	});
	
	mainContainer.addChild([buttonStart]);
	addChild(mainContainer);
}