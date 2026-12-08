local window_rules = {
    {
        name = "zen-settings",
        match = {
            initial_class = "(zen-beta)",
            initial_title = "(Settings)",
        },
        float = true,
    },
    {
        name = "imv",
        match = {
            class = "(imv)",
        },
        float = true,
    },
    {
        name = "suppress-maximize",
        match = {
            class = ".*",
        },
        suppress_event = "maximize",
    },
    {
        name = "xwayland-drag-fix",
        match = {
            class      = "^$",
            title      = "^$",
            xwayland   = 1,
            float      = 1,
            fullscreen = 0,
            pin        = 0,
        },
        no_focus = true,
    },
    {
        name = "floating-telegram-viewer",
        match = {
            class         = "(org.telegram.desktop)",
            initial_title = "(Media viewer)",
        },
        float = true,
    },
}

for _, rule in ipairs(window_rules) do
    hl.window_rule(rule)
end

local layer_rules = {
    {
        name = "shellous-slide",
        match = {
            namespace = "^shellous:(launcher|wallpaperSwitcher)$",
        },
        animation = "slide",
    },
    {
        name = "shellous-noanim",
        match = {
            namespace = "^shellous:(notifs)$",
        },
        animation = "noanim",
    },
}

for _, rule in ipairs(layer_rules) do
    hl.layer_rule(rule)
end
