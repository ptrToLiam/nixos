Lock = "dms ipc call lock lock"
Screenshot = "grimblast --cursor copy output"
ScreenshotArea = "hyprctl keyword animation 'fadeOut,0,0,default'; grimblast copy area; hyprctl keyword animation 'fadeOut,1,4,default'"
Discord = "discord --enable-blink-features=MiddleClickAutoscroll"
Colorpick = "dms ipc call color-picker toggleInstant"

MainMod = "SUPER"

GapsIn = 2
GapsOut = 4

require("colors")

Hyprbars = os.getenv("HYPRBARS_PATH")
