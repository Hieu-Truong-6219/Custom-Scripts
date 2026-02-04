#!/usr/bin/env bash

if ping -c 2 "$SERVER_IP" &> /dev/null; then
    # is up, make down
    ssh root@192.168.0.2 "shutdown -h now" &> /dev/null
    notify-send "Powering down..."
else
    # is down, make up
    notify-send "Powering up..."
    wol "$SERVER_MAC" &> /dev/null
fi
