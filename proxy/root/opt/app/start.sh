#!/bin/sh

set -eu

cd /opt/app

exec ./socksproxy --country "United States" --addr 0.0.0.0:9999 --socks-user user --socks-password password

