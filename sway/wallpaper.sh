#!/bin/bash

#option=$(printf "cipher\nrosepine\nfelix\nmidnightstorm\nfirecracker\nraven\nqueenofthorns" | rofi \
#    -dmenu \
#    -config ~/.config/rofi/themes.rasi \
#    -p "Wallpaper")
#
#case "$option" in 
#    "cipher") /home/crimson/.config/sway/themes/cipher.sh ;;
#    "rosepine") /home/crimson/.config/sway/themes/rosepine.sh;;
#    "felix") /home/crimson/.config/sway/themes/felix.sh;;
#    "midnightstorm") /home/crimson/.config/sway/themes/midnightstorm.sh;;
#    "firecracker") /home/crimson/.config/sway/themes/firecracker.sh;;
#    "raven") /home/crimson/.config/sway/themes/raven.sh;;
#    "queenofthorns") /home/crimson/.config/sway/themes/queenofthorns.sh;;
#
#esac




option=$(printf "firecracker\nfelix\nastolfo\ncrimsonwaves\nteto" | rofi \
    -dmenu \
    -config ~/.config/rofi/themes.rasi \
    -p "Wallpaper")



case "$option" in
	"firecracker") swaybg -i /home/crimson/.config/sway/backgrounds/firecracker.png ;;
	"felix") swaybg -i /home/crimson/.config/sway/backgrounds/felix.png ;;
	"astolfo") swaybg -i /home/crimson/.config/sway/backgrounds/astolfo.png ;;
	"crimsonwaves") swaybg -i /home/crimson/.config/sway/backgrounds/crimsonwaves.png ;;
	"teto") swaybg -i /home/crimson/.config/sway/backgrounds/teto.png ;;


esac
