#!/usr/bin/env bash
set -euo pipefail
curl -fsS https://api.secondlife.com/datafeeds/lindex.txt -o lindex.txt
curl -fsS https://open.er-api.com/v6/latest/USD -o fx.json
LINDEX=$(awk 'NR%2==1{k=$0;next}{printf "%s\"%s\":\"%s\"",(n++?",":""),k,$0}' lindex.txt)
jq -n --argjson l "{$LINDEX}" --slurpfile f fx.json \
  '{lindex:$l, fx:{EUR:$f[0].rates.EUR, VND:$f[0].rates.VND, source:"open.er-api.com", updated:$f[0].time_last_update_utc}}' > rates.json
rm lindex.txt fx.json
