-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Outputs are named in variables.lua; find yours with `hyprctl monitors`.

hl.monitor({
    output    = MONITOR1,
    mode      = "3840x2160@60",
    position  = "0x0",
    -- 3840 / 1.5 = 2560 exactly; non-integer buffer sizes make Hyprland
    -- reject the scale and fall back to 1.
    scale     = "1.5"
})
