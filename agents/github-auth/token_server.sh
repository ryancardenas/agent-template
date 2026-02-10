#!/usr/bin/env bash
set -euo pipefail

TOKEN_LIFETIME=3600
MIN_LIFETIME=300
DEFAULT_PORT=8000
JWT=$( bash generate_jwt.sh )
INSTALLATION_ID=$( bash get_installation_id.sh )
PORT=${PORT:-$DEFAULT_PORT}
TOKEN=""
EXPIRY=0   # unix timestamp

refresh_token () {
  TOKEN=$(curl -s -X POST \
    -H "Authorization: Bearer $JWT" \
    -H "Accept: application/vnd.github+json" \
    https://api.github.com/app/installations/$INSTALLATION_ID/access_tokens \
    | jq -r .token)
  EXPIRY=$(( $(date +%s) + $TOKEN_LIFETIME ))   # 1 hour lifetime
  printf "%s\n" "New expiration time: $EXPIRY"
}

get_token () {
  NOW=$(date +%s)

  if (( NOW + $MIN_LIFETIME >= EXPIRY )); then
    printf "%s\n" "$NOW + $MIN_LIFETIME = $(( $NOW + $MIN_LIFETIME )) >= $EXPIRY"
    printf "%s\n" "$(date +%s) : refreshing token"
    refresh_token
  fi
}

# Server loop
while true; do
  get_token
  printf "%s\n" "$TOKEN" | nc -l -p "$PORT" -s 0.0.0.0 -q 0
done

