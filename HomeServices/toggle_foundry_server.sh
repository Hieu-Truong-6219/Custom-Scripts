#!/usr/bin/bash

if systemctl status foundry &> /dev/null; then
    # is up, make down
    notify-send "Foundry stopping..."
    systemctl stop foundry
else
    # is down, make up
    notify-send "Foundry starting..."
    systemctl start foundry
fi
