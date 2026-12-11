local launch_signal = "flatpak run org.signal.Signal"
local function dms(s)
  return "dms ipc call " .. s
end
-- Binds :: General
local function bind(keys, cmd)
  return { mod = table.concat(keys, " + "), cmd = cmd }
end

local keybinds = {
  bind({ "ALT", "SHIFT", "Return" }, hl.dsp.exec_cmd("foot")),
  bind({ MainMod, "SHIFT", "S" },    hl.dsp.exec_cmd(launch_signal)),
  bind({ MainMod, "SHIFT", "D" },    hl.dsp.exec_cmd(Discord)),
  bind({ MainMod, "SHIFT", "E" },    hl.dsp.exec_cmd("emacs -c -a 'emacs'")),
  bind({ MainMod, "SHIFT", "F" },    hl.dsp.exec_cmd("focus")),
  bind({ "ALT", "Return" },          hl.dsp.exec_cmd("ghostty")),
  bind({ MainMod, "P" },             hl.dsp.exec_cmd(Colorpick)),
  bind({ MainMod, "S" },             hl.dsp.exec_cmd("spotify")),
  bind({ MainMod, "E" },             hl.dsp.exec_cmd("thunar")),
}
for _, b in ipairs(keybinds) do
  hl.bind(b.mod, b.cmd)
end

hl.bind("Print",                   hl.dsp.exec_cmd(ScreenshotArea))
hl.bind("SHIFT + Print",           hl.dsp.exec_cmd(Screenshot))
hl.bind(MainMod .. " + Space",     hl.dsp.exec_cmd(dms("spotlight toggle")))
hl.bind(MainMod .. " + X",         hl.dsp.exec_cmd(dms("powermenu toggle")))
hl.bind(MainMod .. " + M",         hl.dsp.exec_cmd(dms("processlist toggle")))
hl.bind(MainMod .. " + I",         hl.dsp.exec_cmd(dms("settings toggle")))
hl.bind(MainMod .. " + V",         hl.dsp.exec_cmd(dms("clipboard toggle")))
hl.bind(MainMod .. " + CTRL + P",  hl.dsp.exec_cmd(dms("notepad toggle")))
hl.bind(MainMod .. " + CTRL + C",  hl.dsp.exec_cmd(dms("control-center toggle")))
hl.bind(MainMod .. " + N",         hl.dsp.exec_cmd(dms("notifications toggle")))
hl.bind(MainMod .. " + SHIFT + N", hl.dsp.exec_cmd(dms("night toggle")))
hl.bind(MainMod .. " + CTRL + B",  hl.dsp.exec_cmd(dms("bar toggle")))
hl.bind(MainMod .. " + CTRL + Q",  hl.dsp.exec_cmd(Lock))

hl.bind(MainMod .. " + C",         hl.dsp.window.close())
hl.bind("ALT + F4",                hl.dsp.window.kill())
hl.bind(MainMod .. " + F",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(MainMod .. " + CTRL + F",  hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(MainMod .. " + F4",        hl.dsp.exit())
hl.bind(MainMod .. " + right",     hl.dsp.window.resize({ x = 10,  y = 0,   relative = true }),   { repeating = true })
hl.bind(MainMod .. " + left",      hl.dsp.window.resize({ x = -10, y = 0,   relative = true }),   { repeating = true })
hl.bind(MainMod .. " + up",        hl.dsp.window.resize({ x = 0,   y = -10, relative = true }),   { repeating = true })
hl.bind(MainMod .. " + down",      hl.dsp.window.resize({ x = 0,   y = 10,  relative = true }),   { repeating = true })

-- Binds :: Window & Navigation
hl.bind(MainMod .. " + H",                    hl.dsp.focus({ direction = "l" }))
hl.bind(MainMod .. " + L",                    hl.dsp.focus({ direction = "r" }))
hl.bind(MainMod .. " + K",                    hl.dsp.focus({ direction = "u" }))
hl.bind(MainMod .. " + J",                    hl.dsp.focus({ direction = "d" }))
hl.bind(MainMod .. " + comma",                hl.dsp.focus({ monitor = "-1" }))
hl.bind(MainMod .. " + period",               hl.dsp.focus({ monitor = "+1" }))
hl.bind(MainMod .. " + SHIFT + H",            hl.dsp.window.move({ direction = "l" }))
hl.bind(MainMod .. " + SHIFT + L",            hl.dsp.window.move({ direction = "r" }))
hl.bind(MainMod .. " + SHIFT + K",            hl.dsp.window.move({ direction = "u" }))
hl.bind(MainMod .. " + SHIFT + J",            hl.dsp.window.move({ direction = "d" }))
hl.bind(MainMod .. " + SHIFT + comma",        hl.dsp.workspace.move({ monitor = "-1" }))
hl.bind(MainMod .. " + SHIFT + period",       hl.dsp.workspace.move({ monitor = "+1" }))
hl.bind(MainMod .. " + mouse:272",            hl.dsp.window.drag(),   { mouse = true })
hl.bind(MainMod .. " + mouse:273",            hl.dsp.window.resize(), { mouse = true })

-- Binds :: Workspace
hl.bind(MainMod .. " + 0",                    hl.dsp.focus({ workspace = "name:extra" }))
hl.bind(MainMod .. " + SHIFT + 0",            hl.dsp.window.move({ workspace = "name:extra" }))
hl.bind("ALT + SHIFT + 0",                    hl.dsp.window.move({ workspace = "name:extra", follow = false }))
hl.bind(MainMod .. " + CTRL + SHIFT + right", hl.dsp.window.move({ workspace = "+1" }))
hl.bind(MainMod .. " + CTRL + SHIFT + left",  hl.dsp.window.move({ workspace = "-1" }))
hl.bind("ALT + CTRL + SHIFT + right",         hl.dsp.window.move({ workspace = "+1", follow = false }))
hl.bind("ALT + CTRL + SHIFT + left",          hl.dsp.window.move({ workspace = "-1", follow = false }))

hl.bind(MainMod .. " + mouse_down",           hl.dsp.focus({ workspace = "e+1" }))
hl.bind(MainMod .. " + mouse_up",             hl.dsp.focus({ workspace = "e-1" }))
hl.bind(MainMod .. " + Tab",                  hl.dsp.focus({ workspace = "e+1" }))
hl.bind(MainMod .. " + SHIFT + Tab",          hl.dsp.focus({ workspace = "e-1" }))

hl.bind(MainMod .. " + CTRL + right",         hl.dsp.focus({ workspace = "+1" }))
hl.bind(MainMod .. " + CTRL + left",          hl.dsp.focus({ workspace = "-1" }))

for i=1, 9 do
  hl.bind(MainMod .. " + " .. i,              hl.dsp.focus({ workspace = i }))
  hl.bind(MainMod .. " + SHIFT + " .. i,      hl.dsp.window.move({ workspace = i }))
  hl.bind("ALT + SHIFT + " .. i,              hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Binds :: MultiMedia
hl.bind("XF86AudioPlay",         hl.dsp.exec_cmd("playerctl play-pause"),                { locked = true })
hl.bind("XF86AudioNext",         hl.dsp.exec_cmd("playerctl next"),                      { locked = true })
hl.bind("XF86AudioPrev",         hl.dsp.exec_cmd("playerctl previous"),                  { locked = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd(dms("audio mute")),             { locked = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd(dms("audio micmute")),          { locked = true })
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd(dms("audio increment 3")),      { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd(dms("audio decrement 3")),      { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(dms("brightness increment 5 backlight:acpi_video0")), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(dms("brightness decrement 5 backlight:acpi_video0")), { locked = true, repeating = true })

-- Binds :: Gestures
local gestures = {
  { fingers = 3, mods = "",
    direction = "horizontal", action = "workspace" },
  { fingers = 3, mods = MainMod,
    direction = "horizontal", action = "scroll_move"},
  { fingers = 2, mods = MainMod,
    direction = "pinch", action = "cursor_zoom",
      zoom_level = 1, mode = "live" },
}

for _, g in ipairs(gestures) do
  hl.gesture(g)
end

-- Binds :: Submaps
hl.bind(MainMod .. " + R",  hl.dsp.submap("resize"))
hl.define_submap("resize", function()
  local resize_binds = {
    { keys = { "left",  "H" }, x = -10, y =   0 },
    { keys = { "right", "L" }, x =  10, y =   0 },
    { keys = { "up",    "K" }, x =   0, y = -10 },
    { keys = { "down",  "J" }, x =   0, y =  10 },
  }
  for _, b in ipairs(resize_binds) do
    for _, k in ipairs(b.keys) do
      hl.bind(k, hl.dsp.window.resize({ x = b.x, y = b.y, relative = true }), { repeating = true })
      hl.bind(k, hl.dsp.submap("reset"), { release = true })
    end
  end
  hl.bind("escape", hl.dsp.submap("reset"))
end)

hl.bind(MainMod .. " + B", hl.dsp.submap("browser"))
hl.define_submap("browser", function()
  local program_binds = {
    { key = "B", cmd = "brave" },
    { key = "F", cmd = "floorp" },
    { key = "SHIFT + F", cmd = "firefox" },
  }
  for _, program in ipairs(program_binds) do
    hl.bind(program.key, hl.dsp.exec_cmd(program.cmd))
    hl.bind(program.key, hl.dsp.submap("reset"), { release = true })
  end
  hl.bind("escape", hl.dsp.submap("reset"))
end)

hl.bind(MainMod .. "+ SHIFT + V", hl.dsp.submap("video"))
hl.define_submap("video", function()
  local program_binds = {
    { key = "O", cmd = "obs" },
    { key = "K", cmd = "flatpak run org.kde.kdenlive" },
  }
  for _, program in ipairs(program_binds) do
    hl.bind(program.key, hl.dsp.exec_cmd(program.cmd))
    hl.bind(program.key, hl.dsp.submap("reset"), { release = true })
  end
  hl.bind("escape", hl.dsp.submap("reset"))
end)
