#!/usr/bin/bash

if systemctl status foundry &> /dev/null; then
    echo '{"percentage": 100}'
else
    echo '{"percentage": 0}'
fi
