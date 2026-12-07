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
        -- false: let the compositor scale XWayland surfaces, so they come out
        -- the right SIZE. true renders 1:1 with physical pixels, which is
        -- sharper but leaves the app to scale itself -- and the Steam client
        -- can't: STEAM_FORCE_DESKTOPUI_SCALING and -forcedesktopscaling are
        -- both gone from current builds, and Steam's own AutoScaleFactor only
        -- engages in Big Picture mode. So the whole client drew at 1/1.5 size.
        force_zero_scaling = false,

        -- Hyprland defaults this to true, which at a non-integer 1.5x scale
        -- duplicates some pixel rows and not others -- that's what made Steam
        -- look blocky rather than merely soft. Linear filtering instead.
        use_nearest_neighbor = false
    },
    ecosystem = {
        no_update_news = true,
        no_donation_nag = true,
    },
})