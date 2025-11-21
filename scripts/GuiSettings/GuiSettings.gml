function GuiSettings() : GuiContainer() constructor {
    setMaximize();
    setWidth(GAME_W);
    setFlexDirection("column");
    setUsingCache(true);
    setBorderSprite(-1);
	
	SettingsContainer = new GuiContainer();
    SettingsContainer
        .setAutoWidth(true)
        .setAutoHeight(true)
		.setFlexDirection("column")
        .setJustifyContent("left")
        .setAlignItems("end")
        .setPadding([4,0,4,0])
		.setGap(4)
		.setScrollEnabled(true)
	
	SettingsContainer.addChild(["Nothing!"]);
    addChild(SettingsContainer);
}