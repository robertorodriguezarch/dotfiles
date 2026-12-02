#!/usr/bin/env bash

TOUCHPAD="syna801a:00-06cb:cec6-touchpad"
MOUSE="logitech-g502-hero-gaming-mouse"
last_state=""

while true; do
  if hyprctl -j devices | jq -e --arg name "$MOUSE" \
    '.mice[] | select(.name == $name)' >/dev/null; then
    state="false"
  else
    state="true"
  fi

  if [[ "$state" != "$last_state" ]]; then
    if hyprctl eval "hl.device({ name = '$TOUCHPAD', enabled = $state })" |
      grep -qx 'ok'; then
      last_state="$state"
    fi
  fi

  sleep 2
done
