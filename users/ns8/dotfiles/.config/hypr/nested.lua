-- Minimal nested multi-monitor test config (Hyprland >= 0.55)
-- Launch inside a running session with: Hyprland -c ~/.config/hypr/nested.lua

---------------- MONITORS ----------------
-- The nested session starts with one output (WL-1); the start hook adds WL-2.
hl.monitor({ output = "WL-1", mode = "1280x720", position = "0x0",    scale = 1 })
hl.monitor({ output = "WL-2", mode = "1280x720", position = "1280x0", scale = 1 })
hl.monitor({ output = "",     mode = "preferred", position = "auto",  scale = "auto" }) -- fallback

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl output create wayland")
end)

---------------- WORKSPACES ----------------
hl.workspace_rule({ workspace = "1", monitor = "WL-1", default = true })
hl.workspace_rule({ workspace = "2", monitor = "WL-2", default = true })

---------------- LOOK ----------------
hl.config({
    general = {
        border_size = 3,
        gaps_out = 10,
        col = { active_border = "rgb(ff5555)" },
    },
    misc = {
        disable_hyprland_logo = true,
        force_default_wallpaper = 0,
    },
})

---------------- BINDS ----------------
-- ALT, not SUPER: the outer Hyprland grabs SUPER binds first.
local mod  = "ALT"
local term = "kitty"

hl.bind(mod .. " + Return",      hl.dsp.exec_cmd(term))
hl.bind(mod .. " + Q",           hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + E",   hl.dsp.exit())

for i = 1, 9 do
    hl.bind(mod .. " + " .. i,           hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. i,   hl.dsp.window.move({ workspace = i }))
end

-- Cross-monitor focus / movement
hl.bind(mod .. " + period",          hl.dsp.focus({ monitor = "+1" }))
hl.bind(mod .. " + comma",           hl.dsp.focus({ monitor = "-1" }))
hl.bind(mod .. " + SHIFT + period",  hl.dsp.window.move({ monitor = "+1" }))
hl.bind(mod .. " + SHIFT + comma",   hl.dsp.window.move({ monitor = "-1" }))
