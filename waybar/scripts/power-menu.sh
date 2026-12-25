#!/usr/bin/env bash

set -u

accent="#7dcfff"
bg="#1a1b26"
fg="#c0caf5"
border="#3b4261"

theme="
* {
    background: $bg;
    foreground: $fg;
    normal-background: transparent;
    normal-foreground: $fg;
    alternate-normal-background: transparent;
    alternate-normal-foreground: $fg;
    selected-normal-background: $accent;
    selected-normal-foreground: $bg;
    spacing: 4px;
}
window {
    width: 280px;
    border: 1px;
    border-color: $border;
    border-radius: 0;
    padding: 12px;
}
entry {
    placeholder: \"\";
}
listview {
    lines: 4;
    columns: 1;
    spacing: 4px;
    padding: 4px 0 0 0;
}
element {
    padding: 6px 8px;
    border-radius: 0;
}
"

choice=$(
    printf '%s\n' "Logout" "Suspend" "Reboot" "Power off" |
        rofi -dmenu -i -p "Power" -no-custom \
            -font "JetBrainsMono Nerd Font 15" \
            -theme-str "$theme"
)

[ -n "$choice" ] || exit 0

case "$choice" in
    Logout)
        hyprctl dispatch 'hl.dsp.exit()'
        ;;
    Suspend)
        systemctl suspend
        ;;
    Reboot)
        systemctl reboot
        ;;
    "Power off")
        systemctl poweroff
        ;;
esac
