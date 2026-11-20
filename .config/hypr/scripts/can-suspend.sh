#!/usr/bin/env bash

export SYSTEMD_BUS_TIMEOUT=5s

if loginctl list-sessions --no-legend |
    awk '{print $1}' |
    xargs -r loginctl show-session -p Remote -p Service -p State |
    grep -Pzq 'Remote=yes\nService=sshd\nState=active'; then
    exit 1
fi
