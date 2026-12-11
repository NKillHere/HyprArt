-- Just change these if you want to swap things around, like "foot" to "kitty". Just remember that it executes that as a command when activated,
-- so for rofi you need to do "rofi -show drun" as without it, it won't work.
-- Read the wiki for more info: -> https://wiki.hypr.land/configuring/core/dispatchers/#general:exec_cmd

-- Input Settings
hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 is raw input

        touchpad = {
            natural_scroll = true,
        }
    }
})

-- Custom Configuration locations
ha.vars.cfg = {
    apps = {
        foot = ha.vars.bottompath.. "/apps/foot/cfg.ini"
    };
    utils = {
        hyprlock = ha.vars.bottompath.. "/cfg/utils/hyprlock.conf";
    }
}

-- Default Apps
ha.vars.default = {
    apps = {
        terminal = "foot -c ".. ha.vars.cfg.apps.foot , -- foot by default
        fileExplorer = "dbus-launch thunar", -- thunar by default, dbus-launch is there for gvfs support
        appLauncher = "hyprlauncher", -- rofi by default, will be changed to hyprlauncher whenever they add it as an official package in artix repos
        webBrowser = "gtk-launch app.zen_browser.zen", -- zen on flatpak by default, you can change this to the AUR version, but it has systemd as a dependency, so I suggest not to.
        musicPlayer = "audacious"
    },
    startup = {
        wallpaperDaemon = "hyprpaper",
        wallpaper = "hyprpaper -c ".. ha.vars.bottompath.. "/visuals/cache/selected_wallpaper.conf",
        statusBar = "qs"
    },
    discord = "vesktop"; -- vesktop by Default, you need to change it to com\.[organisation]\.[app] for the flatpak version as it is used for global app keybinds.
}