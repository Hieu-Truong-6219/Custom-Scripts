#!/usr/bin/env bash

if ping -c 1 "$SERVER_IP" &> /dev/null; then
    # echo "0" # UP
    echo "{\"percentage\": 0, \"tooltip\": \"https://$SERVER_IP:8006\"}"
else
    # echo "1" # DOWN
    echo "{\"percentage\": 100, \"tooltip\": \"https://$SERVER_IP:8006\"}"
fi
