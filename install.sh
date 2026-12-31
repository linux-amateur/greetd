#!/usr/bin/env bash
set -euo pipefail

[[ "$(id -u)" != "0" ]] && echo "you must run the script as root" && exit 1

mkdir -pv /etc/greetd
cp -fv Config.qml config.toml hyprland.lua shell.qml -t /etc/greetd
