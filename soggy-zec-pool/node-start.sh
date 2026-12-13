#!/bin/bash
set -euo pipefail
# Dashboard writes validated settings atomically. Read only a narrowly scoped
# address file, never source or evaluate its contents.
while true; do
  address=""
  if [[ -f /node-config/payout ]]; then
    address=$(cat /node-config/payout)
  fi
  if [[ "$address" =~ ^t1[1-9A-HJ-NP-Za-km-z]{33}$ ]]; then
    export ZAKURA_MINING__MINER_ADDRESS="$address"
    exec /usr/local/bin/entrypoint.sh zakurad start
  fi
  sleep 3
done
