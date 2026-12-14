#!/usr/bin/env bash
#
# notify.sh — publish the "passion project" nudge to an ntfy topic.
#
# The topic defaults to "metabuild" (the channel you're subscribed to on your
# phone) but can be overridden with the NTFY_TOPIC env var.
#
# Delivery times are scheduled server-side via ntfy's At/Timezone headers, so
# the nudges land at the same local clock times year-round, DST or not. The
# times live here, in SCHEDULE — the single source of truth.
#
# Usage:
#   tool/notify.sh                 # publishes to the "metabuild" topic
#   NTFY_TOPIC=other tool/notify.sh

set -euo pipefail

SERVER="${NTFY_SERVER:-https://ntfy.sh}"
TIMEZONE="${NTFY_TIMEZONE:-America/Chicago}"
NTFY_TOPIC="${NTFY_TOPIC:-metabuild}"
TITLE="metabuild is waiting"
BODY="metabuild isn't going anywhere — vision, roadmap, flow state, all still here. One tap and you're back in. No rush; it'll be here when you're ready."
URL="https://aymswick.github.io/metabuild/"

# Local times at which the nudge should arrive, one per scheduled message.
SCHEDULE=("11am" "4:45pm")

for when in "${SCHEDULE[@]}"; do
  curl -fsS \
    -H "Title: ${TITLE}" \
    -H "Tags: ${TAGS:-sparkles}" \
    -H "Click: ${URL}" \
    -H "Priority: default" \
    -H "Timezone: ${TIMEZONE}" \
    -H "At: ${when}" \
    -d "${BODY}" \
    "${SERVER}/${NTFY_TOPIC}" \
    -o /dev/null
done