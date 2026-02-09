#!/bin/sh
set -eu

TARGET_IP="192.168.7.1"

uci set network.lan.ipaddr="$TARGET_IP"
uci commit network

if [ -x /etc/init.d/network ]; then
  /etc/init.d/network reload
fi

echo "Updated LAN IP to $TARGET_IP"
