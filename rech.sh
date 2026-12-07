#!/bin/bash
SEUIL=${1:-50}
REP=/var/log/debsecan
SUITE=$(. /etc/os-release && echo "$VERSION_CODENAME")
mkdir -p "$REP"
RES=$(debsecan --suite "$SUITE")
echo "$RES" > "$REP/rapport_$(date +%F_%H-%M).txt"
TOTAL=$(echo "$RES" | grep -c .)
echo "$(date +%F_%H-%M),$TOTAL" >> "$REP/historique.csv"
if [ "$TOTAL" -gt "$SEUIL" ]; then
    logger -t rech.sh "ALERTE : $TOTAL CVE (seuil $SEUIL)"
fi
