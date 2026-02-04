#!/usr/bin/env bash

if tailscale status &> /dev/null; then
    # is up, make down
    tailscale down
    notify-send "VPN off"
else
    # is down, make up
    tailscale up
    notify-send "VPN on"
fi
