-- Just CTRL+F to search for what keybind you want to change.
-- Some combination may require a more complex method, read the wiki for more info: -> https://wiki.hypr.land/configuring/core/binds/

prequire("cfg/defaults")
prequire("scripts")
prequire("envariables/cursor")
prequire("visuals/vmaster")

local mainMod = "SUPER"
local sideMod1 = "SHIFT"
local sideMod2 = "CTRL"
local sideMod3 = "ALT"

--- Apps
-- Open Terminal (foot by default)
hl.bind(mainMod.. " + RETURN", hl.dsp.exec_cmd(ha.vars.default.apps.terminal))

-- Open File Explorer (thunar by default)
hl.bind(mainMod.. " + E", hl.dsp.exec_cmd(ha.vars.default.apps.fileExplorer))

-- Open Web Browser (zen by default)
hl.bind(mainMod.. " + B", hl.dsp.exec_cmd(ha.vars.default.apps.webBrowser))

-- Open App Launcher/Menu (hyprlauncher by default)
hl.bind(mainMod.. " + D", hl.dsp.exec_cmd(ha.vars.default.apps.appLauncher))

-- Open Theme Manager
hl.bind(mainMod.. " + ".. sideMod1.. " + T", hl.dsp.exec_cmd(ha.vars.default.startup.statusBar.. " ipc call theme togglePopup"))

-- Open Screenshot App (hyprcapture by default)
hl.bind("Print", function()
    hl.plugin.hyprcapture.open("window", {save = false, clipboard = true})
end)
hl.bind(sideMod1.. " + Print", function()
    hl.plugin.hyprcapture.open("window", {save = true, clipboard = false})
end)

-- Open Music Player (audacious by default)
hl.bind(mainMod.. "+ A", hl.dsp.exec_cmd(ha.vars.default.apps.musicPlayer))

-- Open Clipboard, Clear clipboard
hl.bind(mainMod.. " + V", hl.dsp.exec_cmd("cliphist list | hyprlauncher -m | cliphist decode | wl-copy"))
hl.bind(mainMod.. " + ".. sideMod1.. " + ".. sideMod2.. " + Delete", hl.dsp.exec_cmd("cliphist wipe")) -- TODO: add notification or sfx for feedback to user

-- Enable blue light filter (hyprsunset by default)
-- hl.bind(mainMod.. " + ".. sideMod1.. " + S", hl.dsp.exec_cmd("hyprsunset"))

--- Global App Keybinds
-- OBS

hl.bind("F8",              hl.dsp.pass({ window = [[class:com\.obsproject\.Studio]] })) -- You can use this for Replay Buffer/Clipping
hl.bind(mainMod.. " + F3", hl.dsp.send_shortcut({mods = "", key = "F3", window = [[class:com\.obsproject\.Studio]] })) -- Useful bind, can use to set the window capture

-- Discord & Discord Alternatives
hl.bind(mainMod.. " + KP_End",  hl.dsp.send_shortcut({mods = "CTRL + SHIFT", key = "M", window = "class:".. ha.vars.default.discord}))
hl.bind(mainMod.. " + KP_Next", hl.dsp.send_shortcut({mods = "CTRL + SHIFT", key = "D", window = "class:".. ha.vars.default.discord}))


--- Actions
-- Things that change how hyprland displays things, such as changing focus to other windows

hl.bind(mainMod.. " + Q",                       hl.dsp.window.close()) -- close window
hl.bind(mainMod .. " + " .. sideMod1 .. " + Q", hl.dsp.window.kill()) -- kill stubborn window

hl.bind(mainMod.. " + ".. sideMod1.." + ".. sideMod2.. " + M", hl.dsp.exec_cmd("hyprshutdown -vt 2")) -- Exit Hyprland. TODO: Add to install script: https://wiki.hypr.land/hypr-ecosystem/user/hyprshutdown/#nvidia--sddm-users

hl.bind(mainMod.. " + F",                    hl.dsp.window.fullscreen({mode = "maximized", action = "toggle"})) -- Maximise or "Fake" fullscreen
hl.bind(mainMod.. " + ".. sideMod1.. " + F", hl.dsp.window.fullscreen({mode = "fullscreen", action = "toggle"})) -- Fullscreen

hl.bind(mainMod.. " + SPACE", hl.dsp.window.float({action = "toggle"})) -- toggle float

hl.bind(mainMod.. " + L", ha.funcs.vmaster.swap_layout)

-- Move focus with mainMod + arrow keys
hl.bind(mainMod.. " + left",  hl.dsp.focus({direction = "left"}))
hl.bind(mainMod.. " + right", hl.dsp.focus({direction = "right"}))
hl.bind(mainMod.. " + up",    hl.dsp.focus({direction = "up"}))
hl.bind(mainMod.. " + down",  hl.dsp.focus({direction = "down"}))

-- Move window to a direction with mainMod + arrow keys
hl.bind(mainMod.. " + ".. sideMod1.. "+ left",  hl.dsp.window.move({direction = "left"}))
hl.bind(mainMod.. " + ".. sideMod1.. "+ right", hl.dsp.window.move({direction = "right"}))
hl.bind(mainMod.. " + ".. sideMod1.. "+ up",    hl.dsp.window.move({direction = "up"}))
hl.bind(mainMod.. " + ".. sideMod1.. "+ down",  hl.dsp.window.move({direction = "down"}))

-- Changing workspace logic
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod.. " + ".. key,         hl.dsp.focus({workspace = i})) -- Switch workspaces with mainMod + [0-9]
    hl.bind(mainMod.. " + ".. sideMod1.. " + ".. key, hl.dsp.window.move({workspace = i})) -- Move active window to a workspace with mainMod + SHIFT + [0-9]
end


-- Scroll through non-empty workspaces with mainMod + scroll
hl.bind(mainMod.. " + mouse_down", hl.dsp.focus({workspace = "e+1"}))
hl.bind(mainMod.. " + mouse_up",   hl.dsp.focus({workspace = "e-1"}))
-- Cycle through non-empty workspaces
hl.bind(mainMod .. " + TAB", hl.dsp.focus({workspace = "e+1"}))

hl.bind(mainMod.. " + ".. sideMod3.. " + left",  hl.dsp.focus({workspace = "e-1"}))
hl.bind(mainMod.. " + ".. sideMod3.. " + right", hl.dsp.focus({workspace = "e+1"}))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod.. " + mouse:272", hl.dsp.window.drag(),   {mouse = true})
hl.bind(mainMod.. " + mouse:273", hl.dsp.window.resize(), {mouse = true})

-- Laptop + Old keyboard functionality
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 2 @DEFAULT_AUDIO_SINK@ 5%+"), {locked = true, repeating = true})
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      {locked = true, repeating = true})
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     {locked = true, repeating = true})
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   {locked = true, repeating = true})
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  {locked = true, repeating = true})
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  {locked = true, repeating = true})

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       {locked = true})
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), {locked = true})
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), {locked = true})
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   {locked = true})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- Locking functionality (will be changed later)
hl.bind(sideMod2.. " + ".. sideMod3.. " + P", hl.dsp.exec_cmd("wlogout"))