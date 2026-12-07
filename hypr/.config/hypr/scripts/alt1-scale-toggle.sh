#!/usr/bin/env bash
# Toggle HDMI-A-1 between the desktop scale (1.5) and a gaming scale (2.0).
#
# WHY: Alt1 only recognises the RS3 UI at 100% in-game interface scaling, so we
# must NOT use RS3's interface scaling to enlarge the game. Instead we enlarge
# via the COMPOSITOR: Alt1 captures the game's logical-resolution buffer (still
# 100% UI) while Hyprland scales it up for your eyes -- the same idea as Windows
# display scaling. Bump the scale only while playing, revert afterwards.
#
# Bound to SUPER+G (see binds.lua). Runtime-only: monitors.lua stays at 1.5, so
# a Hyprland restart returns you to the desktop scale. Also refits the running
# RuneScape + Alt1 overlay to the new logical size, because window rules only
# apply when a window first opens.
set -euo pipefail

MON="HDMI-A-1"
MODE="3840x2160@60"
POS="0x0"
PHYS_W=3840
PHYS_H=2160
DESKTOP_SCALE="1.5"
GAMING_SCALE="2.0"

cur=$(hyprctl -j monitors | jq -r --arg m "$MON" '.[] | select(.name==$m) | .scale')

# Currently zoomed in for gaming (scale >= 1.75)? Then go back to the desktop.
if awk "BEGIN{exit !($cur >= 1.75)}"; then
    new="$DESKTOP_SCALE"; label="desktop"
else
    new="$GAMING_SCALE"; label="gaming"
fi

# NOTE: the Lua config parser rejects `hyprctl keyword`; the runtime path is
# `hyprctl eval` with the same hl.monitor() call used in monitors.lua.
hyprctl eval "hl.monitor({ output = \"$MON\", mode = \"$MODE\", position = \"$POS\", scale = \"$new\" })" >/dev/null

# RuneScape is XWayland. misc.lua sets xwayland.force_zero_scaling=true, which
# makes XWayland windows render at native pixels and IGNORE the monitor scale --
# so without this the game would be the one window that doesn't grow. Turn it OFF
# for gaming (at integer 2.0 the 2x upscale is crisp), back ON for the desktop.
if [ "$label" = "gaming" ]; then fzs="false"; else fzs="true"; fi
hyprctl eval "hl.config({ xwayland = { force_zero_scaling = $fzs } })" >/dev/null

# New logical monitor size = physical / scale.
lw=$(awk "BEGIN{printf \"%d\", $PHYS_W/$new}")
lh=$(awk "BEGIN{printf \"%d\", $PHYS_H/$new}")

# Refit the game and the Alt1 overlay to fill the monitor. Target the overlay by
# TITLE so we never touch the small Alt1 toolbar (same class, different title).
for sel in "class:^(RuneScape)\$" "title:^(Alt1Lite overlay window)\$"; do
    hyprctl dispatch movewindowpixel   "exact 0 0,$sel"     >/dev/null 2>&1 || true
    hyprctl dispatch resizewindowpixel "exact $lw $lh,$sel" >/dev/null 2>&1 || true
done

hyprctl notify -1 2500 "rgb(88cc88)" "Scale: $label ($new) -> ${lw}x${lh}" >/dev/null 2>&1 || true
