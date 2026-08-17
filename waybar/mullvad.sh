#!/bin/bash

# Check connection status using the mullvad CLI
STATUS=$(mullvad status 2>/dev/null)

if echo "$STATUS" | grep -q "Connected"; then
    # Optional: extract location/relay info if desired, or just show a label
    # E.g., "Connected" or the specific relay name
    TEXT=" VPN"
    ALT="connected"
    TOOLTIP="Mullvad: Connected"
elif echo "$STATUS" | grep -q "Connecting"; then
    TEXT="󱑓 VPN"
    ALT="connecting"
    TOOLTIP="Mullvad: Connecting..."
else
    TEXT=" VPN"
    ALT="disconnected"
    TOOLTIP="Mullvad: Disconnected"
fi

# Output JSON for Waybar
printf '{"text": "%s", "alt": "%s", "tooltip": "%s"}\n' "$TEXT" "$ALT" "$TOOLTIP"
