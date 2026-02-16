#!/bin/bash

choice=$(printf \
    "Audio\nNetwork\nDisplay\nBluetooth\nInput\nPower\nSystem Info" |
    wofi --dmenu -i -p "Settings")

case "$choice" in
Audio) pavucontrol ;;
Network) nm-connection-editor ;;
Display) wdisplays ;;
Bluetooth) blueman-manager ;;
Input) lxqt-config-input ;;
Power) ~/.config/sway/scripts/power.sh ;;
"System Info") foot -e neofetch ;;
esac
