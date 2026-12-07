#!/bin/bash
[ "$EUID" -eq 0 ] || { echo "Lancer avec sudo." >&2; exit 1; }
SCRIPT="$(dirname "$(readlink -f "$0")")/rech.sh"
( crontab -l 2>/dev/null | grep -vF "$SCRIPT"; echo "* * * * * $SCRIPT >> /var/log/rech.log 2>&1" ) | crontab -
crontab -l | grep -F "$SCRIPT"
