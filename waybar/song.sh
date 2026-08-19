#!/bin/bash
if playerctl status 2>/dev/null | grep -q "Playing"; then
    title=$(playerctl metadata title 2>/dev/null)
    artist=$(playerctl metadata artist 2>/dev/null)
TEXT="${artist:-Unknown} - ${title:-Unknown}"
else
    TEXT="No media playing"
fi



printf '{"text": "%s"}\n' "$TEXT"
