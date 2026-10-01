local commands = {
    -- "QS_DISABLE_HOT_RELOAD=1 quickshell -d",
    "copyq --start-server",
    "awww-daemon",
    "hypridle",
    -- "ibus-daemon -drx"
}

hl.on("hyprland.start", function()
    for _, cmd in ipairs(commands) do
        hl.exec_cmd(cmd)
    end
end)
