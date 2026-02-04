#!/bin/bash


get_public_ip() {
    echo "$(curl -s ifconfig.me -4)"
}

header() {
    gum style \
        --border double \
        --padding "1 2" \
        --border-foreground 212 \
        "Current VPN: $1 ($(get_public_ip))"
}

export CURRENT_VPN=$(~/Documents/CodeProjects/HomeServices/ping_vpn.sh)
export VPN_SERVICE=$(jq -r ".Service" <<< "$CURRENT_VPN")

# Display header with current VPN and public ip
[[ -n "$CURRENT_VPN" ]] && header "$VPN_SERVICE" || header "None"

# Choosing VPN to use
ACTIVE_VPN=$(gum choose \
    "Proton" \
    "Tailscale" \
    "None")

# Exiting early when quitting
[[ $? -ne 0 ]] && exit 1

# Disabling existing VPNS
gum spin --show-error --title "Disabling existing VPNs..." -- bash -c '
    case "$VPN_SERVICE" in
        "Proton") protonvpn disconnect ;;
        "Tailscale") tailscale down ;;
        *) ;;
    esac
'

# Connecting to VPN
case "$ACTIVE_VPN" in
    "Proton") protonvpn connect ;;
    "Tailscale") tailscale up ;;
    *) ;;
esac


