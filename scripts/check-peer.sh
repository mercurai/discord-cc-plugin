#!/usr/bin/env sh
# check-peer.sh — verify discord peer is registered in the choir registry.
# Used by the SessionStart hook. Exits 0 always; prints a warning to
# stderr if discord is not found so the session receives the message as
# context without failing hard.
if choir list --json 2>/dev/null | grep -q '"name":"discord"'; then
  exit 0
fi
echo "choir-discord: discord peer not registered — run 'sh plugins/discord/scripts/install.sh' to start the adapter" >&2
exit 0
