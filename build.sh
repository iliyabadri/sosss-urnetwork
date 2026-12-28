#!/bin/bash

set -eu

SCRIPT_DIR="$(cd -- "$(dirname -- "$(readlink -f -- "$0")")" && pwd)"

cd "${SCRIPT_DIR}/proxy/root/opt/app"

TEMP_REPO_URL="https://github.com/urnetwork/proxy.git"
TEMP_REPO_DIR="${SCRIPT_DIR}/proxy/root/opt/app/proxy"

if [ -d "${TEMP_REPO_DIR}/.git" ]; then
  git -C "${TEMP_REPO_DIR}" pull
else
  git clone "${TEMP_REPO_URL}" "${TEMP_REPO_DIR}"
fi

TEMP_REPO_URL="https://github.com/urnetwork/connect.git"
TEMP_REPO_DIR="${SCRIPT_DIR}/proxy/root/opt/app/connect"

if [ -d "${TEMP_REPO_DIR}/.git" ]; then
  git -C "${TEMP_REPO_DIR}" pull
else
  git clone "${TEMP_REPO_URL}" "${TEMP_REPO_DIR}"
fi

cd "${SCRIPT_DIR}"

TEMP_REPO_URL="https://github.com/urnetwork/glog.git"
TEMP_REPO_DIR="${SCRIPT_DIR}/proxy/root/opt/app/glog"

if [ -d "${TEMP_REPO_DIR}/.git" ]; then
  git -C "${TEMP_REPO_DIR}" pull
else
  git clone "${TEMP_REPO_URL}" "${TEMP_REPO_DIR}"
fi

TEMP_REPO_URL="https://github.com/urnetwork/userwireguard.git"
TEMP_REPO_DIR="${SCRIPT_DIR}/proxy/root/opt/app/userwireguard"

if [ -d "${TEMP_REPO_DIR}/.git" ]; then
  git -C "${TEMP_REPO_DIR}" pull
else
  git clone "${TEMP_REPO_URL}" "${TEMP_REPO_DIR}"
fi

TEMP_REPO_URL="https://github.com/urnetwork/quic-go.git"
TEMP_REPO_DIR="${SCRIPT_DIR}/proxy/root/opt/app/quic-go"

if [ -d "${TEMP_REPO_DIR}/.git" ]; then
  git -C "${TEMP_REPO_DIR}" pull
else
  git clone "${TEMP_REPO_URL}" "${TEMP_REPO_DIR}"
fi

TEMP_REPO_URL="https://github.com/urnetwork/gvisor.git"
TEMP_REPO_DIR="${SCRIPT_DIR}/proxy/root/opt/app/gvisor"

if [ -d "${TEMP_REPO_DIR}/.git" ]; then
  git -C "${TEMP_REPO_DIR}" pull
else
  git clone "${TEMP_REPO_URL}" "${TEMP_REPO_DIR}"
fi


cd "${SCRIPT_DIR}"

export COMPOSE_PROJECT_NAME=server-stack-urnetwork

docker compose -f ./docker-compose.yml build --no-cache  