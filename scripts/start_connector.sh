#!/bin/sh
# Manage the SiLA2 Opentrons Flex connector service.
# Usage: ssh root@<host> "sh /data/start_connector.sh [start|stop|restart|status]"
# Default action is restart.
#
# The systemd service (installed by install_connector_service.sh) runs the connector.
# This script clears a failed state left by earlier restarts, then hands the action
# to systemctl. It doesn't kill connector processes started outside systemd: a
# pattern like 'connector start' also matches unrelated commands. If one is holding
# the hardware, find it with `ps | grep connector` and stop it by PID.
set -e

ACTION="${1:-restart}"

systemctl reset-failed sila2-connector 2>/dev/null || true
systemctl "$ACTION" sila2-connector
