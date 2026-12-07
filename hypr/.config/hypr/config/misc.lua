hl.config({
    dwindle = {
        preserve_split = true,
    },
    misc = {
        col = {
            splash = CACHYLGREEN,
        },
        middle_click_paste = false,
        enable_swallow = true,
        swallow_regex = "(kitty|ghostty|[Kk]onsole|Alacritty|gnome-terminal|xfce[0-9]?-terminal)",
        vrr = 3,
    },
    xwayland = {
        -- false: XWayland surfaces are scaled by the compositor, so they come
        -- out the right SIZE. true renders them 1:1 with physical pixels, which
        -- is sharper but leaves the app to scale itself -- and Steam's client
        -- has no self-scaling option left (STEAM_FORCE_DESKTOPUI_SCALING and
        -- -forcedesktopscaling are both absent from current builds), so the
        -- whole client renders at 1/1.5 size. Mild softness beats unreadable.
        force_zero_scaling = false
    },
    ecosystem = {
        no_update_news = true,
        no_donation_nag = true,
    },
})