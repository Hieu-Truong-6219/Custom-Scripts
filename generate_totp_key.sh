TOTP=$(oathtool "$1" -b --totp)
notify-send "$2: $TOTP"
echo "$TOTP" | wl-copy
