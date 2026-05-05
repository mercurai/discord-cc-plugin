#!/usr/bin/env sh
# install.sh — install and enable the choir-discord systemd user service.
# Idempotent: skips unit creation if it already exists.
set -e

UNIT_NAME="choir-discord.service"
UNIT_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

mkdir -p "$UNIT_DIR"

if [ -f "$UNIT_DIR/$UNIT_NAME" ]; then
  echo "choir-discord: $UNIT_NAME already installed, skipping unit creation"
else
  cat > "$UNIT_DIR/$UNIT_NAME" <<EOF
[Unit]
Description=Choir Discord bridge adapter
After=network.target

[Service]
Type=simple
ExecStart=bun run $REPO_ROOT/adapters/discord/bridge.ts
Restart=on-failure
RestartSec=5

[Install]
WantedBy=default.target
EOF
  echo "choir-discord: wrote $UNIT_DIR/$UNIT_NAME"
fi

systemctl --user daemon-reload
systemctl --user enable "$UNIT_NAME"
systemctl --user start "$UNIT_NAME"
echo "choir-discord: service enabled and started"
