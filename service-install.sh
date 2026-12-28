#!/bin/bash

set -eu

SCRIPT_DIR="$(cd -- "$(dirname -- "$(readlink -f -- "$0")")" && pwd)"

cd "${SCRIPT_DIR}"

sudo cp "$SCRIPT_DIR/server-stack-urnetwork.service" /etc/systemd/system/server-stack-urnetwork.service

sudo chown -R root:root /etc/systemd/system/server-stack-urnetwork.service
sudo chmod 755 /etc/systemd/system/server-stack-urnetwork.service

sudo systemctl daemon-reload

sudo systemctl disable server-stack-urnetwork.service

sudo systemctl stop server-stack-urnetwork.service

sudo systemctl status server-stack-urnetwork.service --no-pager