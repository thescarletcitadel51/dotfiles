#!/bin/bash

# Ensure jq is available
if ! command -v jq &> /dev/null; then
    echo "Error: jq is required." >&2
    exit 1
fi

# Subscribe to Sway window focus events
swaymsg -t subscribe -m '["window"]' | while read -r event; do
    # Check if the event type is a focus change
    if echo "$event" | jq -e '.change == "focus"' >/dev/null; then
        # Fetch the geometry of the currently focused window
        read -r x y w h < <(swaymsg -t get_tree | jq -r '
            recurse(.nodes[], .floating_nodes[]) | 
            select(.focused? == true) | 
            .rect | 
            "\(.x) \(.y) \(.width) \(.height)"
        ')

        # If a valid window rect is found, move the mouse to its center
        if [ -n "$w" ] && [ "$w" -gt 0 ] && [ "$w" != "null" ]; then
            center_x=$(( x + w / 2 ))
            center_y=$(( y + h / 2 ))
            swaymsg seat - cursor set "$center_x" "$center_y"
        fi
    fi
done
