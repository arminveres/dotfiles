#!/usr/bin/env sh
# TLP profile indicator/toggle for waybar custom/tlp.
# /run/tlp/last_pwr: "<profile> <power source>", profile 0=performance 1=balanced 2=power-saver
# Usage: tlp.sh          print waybar JSON
#        tlp.sh toggle   power-saver <-> automatic (AC/BAT default)
# Sudo rule for exact args: hosts/x1c/power-management.nix

tlp=/run/current-system/sw/bin/tlp
profile=$(cut -d' ' -f1 /run/tlp/last_pwr 2>/dev/null)

if [ "$1" = toggle ]; then
    if [ "$profile" = 2 ]; then
        sudo "$tlp" start
    else
        sudo "$tlp" power-saver
    fi
    pkill -RTMIN+8 waybar
    exit
fi

case $profile in
2) text=󰌪 class=saver tip="power-saver (click: auto)" ;;
0) text=󰓅 class=performance tip="performance (click: power-saver)" ;;
*) text=󰾅 class=balanced tip="balanced (click: power-saver)" ;;
esac
printf '{"text":"%s","class":"%s","tooltip":"TLP: %s"}\n' "$text" "$class" "$tip"
