#!/bin/sh

set -eu

cd /opt/app

export GOPROXY=https://go.iranserver.com/repository/go/

exec ./socksproxy --country "United States" --addr 0.0.0.0:9999 --socks-user user --socks-password password

