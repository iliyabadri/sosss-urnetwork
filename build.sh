#!/bin/bash

set -eu

SCRIPT_DIR="$(cd -- "$(dirname -- "$(readlink -f -- "$0")")" && pwd)"

mkdir -p "${SCRIPT_DIR}/.tmp"

cd "${SCRIPT_DIR}/.tmp"

### 1. proxy

TEMP_REPO_URL="https://github.com/urnetwork/proxy.git"
TEMP_REPO_DIR="${SCRIPT_DIR}/.tmp/proxy"

if [ -d "${TEMP_REPO_DIR}/.git" ]; then
  git -C "${TEMP_REPO_DIR}" pull
else
  git clone "${TEMP_REPO_URL}" "${TEMP_REPO_DIR}"
fi

### 2. connect

TEMP_REPO_URL="https://github.com/urnetwork/connect.git"
TEMP_REPO_DIR="${SCRIPT_DIR}/.tmp/connect"

if [ -d "${TEMP_REPO_DIR}/.git" ]; then
  git -C "${TEMP_REPO_DIR}" pull
else
  git clone "${TEMP_REPO_URL}" "${TEMP_REPO_DIR}"
fi

### 3. glog

TEMP_REPO_URL="https://github.com/urnetwork/glog.git"
TEMP_REPO_DIR="${SCRIPT_DIR}/.tmp/glog"

if [ -d "${TEMP_REPO_DIR}/.git" ]; then
  git -C "${TEMP_REPO_DIR}" pull
else
  git clone "${TEMP_REPO_URL}" "${TEMP_REPO_DIR}"
fi

### 4. userwireguard

TEMP_REPO_URL="https://github.com/urnetwork/userwireguard.git"
TEMP_REPO_DIR="${SCRIPT_DIR}/.tmp/userwireguard"

if [ -d "${TEMP_REPO_DIR}/.git" ]; then
  git -C "${TEMP_REPO_DIR}" pull
else
  git clone "${TEMP_REPO_URL}" "${TEMP_REPO_DIR}"
fi

### 5. quic-go

TEMP_REPO_URL="https://github.com/urnetwork/quic-go.git"
TEMP_REPO_DIR="${SCRIPT_DIR}/.tmp/quic-go"

if [ -d "${TEMP_REPO_DIR}/.git" ]; then
  git -C "${TEMP_REPO_DIR}" pull
else
  git clone "${TEMP_REPO_URL}" "${TEMP_REPO_DIR}"
fi

### 6. gvisor

TEMP_REPO_URL="https://github.com/urnetwork/gvisor.git"
TEMP_REPO_DIR="${SCRIPT_DIR}/.tmp/gvisor"

if [ -d "${TEMP_REPO_DIR}/.git" ]; then
  git -C "${TEMP_REPO_DIR}" pull
else
  git clone "${TEMP_REPO_URL}" "${TEMP_REPO_DIR}"
fi


GOPROXY=https://go.iranserver.com/repository/go/ go -C "${SCRIPT_DIR}/.tmp/proxy/socks" mod tidy
GOPROXY=https://go.iranserver.com/repository/go/ go -C "${SCRIPT_DIR}/.tmp/proxy/socks" mod download
GOPROXY=https://go.iranserver.com/repository/go/ go -C "${SCRIPT_DIR}/.tmp/proxy/socks" build -o socksproxy .
cp "${SCRIPT_DIR}/.tmp/proxy/socks/socksproxy" "${SCRIPT_DIR}/proxy/root/opt/app/socksproxy"

cd "${SCRIPT_DIR}"

export COMPOSE_PROJECT_NAME=server-stack-urnetwork

docker compose -f ./docker-compose.yml build --no-cache  