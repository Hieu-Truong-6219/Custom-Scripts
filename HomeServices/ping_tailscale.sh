#!/usr/bin/env bash

if tailscale status &> /dev/null; then
    # echo "0" # UP
    echo '{ "text": "<span color=\"#AB4646\">TAILSCALE</span>"}'
else
    echo "OFF"
fi
