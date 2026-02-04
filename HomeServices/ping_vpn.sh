#!/bin/bash

# ARGS:
#   $1: command to get vpn status
#   $2: service name
#   $3: command to get active status from status json
#   $4: color to display text
get_payload ()
{
    local status_json="$($2)"
    local service="$1"
    local service_colored="<span color='$4'>$1</span>"
    local active_jq="$3"
    jq -n -c \
        --arg service "$service" \
        --argjson active "$(jq -r "$active_jq" <<< "$status_json")" \
        --arg service_colored "$service_colored" \
        '{ "Service": $service, "Active": $active, "text": $service_colored }'
}

get_active()
{
    for payload in "$@"; do
        [[ $(jq -r ".Active" <<< "$payload") == "true" ]] && echo "$payload"
    done
}

TAILSCALE_PAYLOAD=$(get_payload "Tailscale" "tailscale status --json" '.BackendState == "Running"' "#444343")
PROTON_PAYLOAD=$(get_payload "Proton" "protonvpn status --json" '.Active' "#6A49FA")

ACTIVE_VPN=$(get_active "$TAILSCALE_PAYLOAD" "$PROTON_PAYLOAD")
[[ -n "$ACTIVE_VPN" ]] && echo "$ACTIVE_VPN" || exit 1
