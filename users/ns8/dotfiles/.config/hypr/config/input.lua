hl.config({
    input = {
        kb_layout    = "us",
        kb_variant   = "",
        kb_model     = "",
        kb_options   = "",
        kb_rules     = "",
        repeat_rate  = 40,
        repeat_delay = 300,

        numlock_by_default = true,
        follow_mouse = 1,

        touchpad = {
            disable_while_typing = true,
            natural_scroll = true,
            scroll_factor = 0.75,
        },

        accel_profile = "adaptive",
        sensitivity = 0.0,

        -- scroll_method = on_button_down
        -- scroll_button = 274
        -- scroll_button_lock = 0
    }
})

-- idk wtf this mouse is doing but this makes it always work (i think)
-- bluetooth
hl.device({ name = "compx-atk-ghost-extreme", sensitivity = -1.0 })
hl.device({ name = "compx-atk-ghost-extreme-1", sensitivity = -1.0 })
hl.device({ name = "compx-atk-ghost-extreme-mouse", sensitivity = -1.0 })
-- for the wireless receiver instead of bluetooth
hl.device({ name = "om6239-2.4g-wireless-receiver-1", sensitivity = -1.0 })

hl.device({ name = "logitech-mx-master-3s-for-mac", sensitivity = -0.5 })

hl.device({ name = "inphicmouse", sensitivity = -1.0 })
