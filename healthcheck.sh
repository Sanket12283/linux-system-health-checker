#!/usr/bin/env bash
# ==============================================================================
# Script Name: healthcheck.sh
# Description: Enterprise Linux System Health Checker & Diagnostic Tool
# ==============================================================================

set -uo pipefail

# Colors for terminal output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

CONFIG_FILE="${CONFIG_FILE:-$(dirname "$0")/../config/health-check.conf}"
if [[ -f "$CONFIG_FILE" ]]; then
    source "$CONFIG_FILE"
else
    CPU_WARN_THRESHOLD=80
    MEM_WARN_THRESHOLD=85
    DISK_WARN_THRESHOLD=90
    MONITORED_SERVICES="ssh cron"
    LOG_DIR="./logs"
fi

mkdir -p "$LOG_DIR"
TIMESTAMP=$(date +'%Y-%m-%d_%H-%M-%S')
LOG_FILE="$LOG_DIR/health-report-$TIMESTAMP.log"

{
    echo "=================================================="
    echo "       ENTERPRISE LINUX SYSTEM HEALTH CHECK       "
    echo "=================================================="
    echo "Generated on: $(date)"
    echo "Hostname    : $(hostname)"
    echo "Kernel      : $(uname -r)"
    echo "Uptime      : $(uptime -p)"
    echo "--------------------------------------------------"
    
    echo -e "\n[1] SYSTEM UPTIME & LOAD"
    uptime

    echo -e "\n[2] DISK USAGE CHECK"
    df -h

    echo -e "\n[3] MEMORY USAGE"
    free -h

    echo -e "\n[4] CPU INFORMATION"
    lscpu 2>/dev/null || cat /proc/cpuinfo | grep name | head -2

    echo -e "\n[5] CRITICAL SERVICES STATUS"
    for svc in $MONITORED_SERVICES; do
        if systemctl is-active --quiet "$svc" 2>/dev/null; then
            echo -e "  - Service [$svc]: \033[0;32mACTIVE\033[0m"
        else
            echo -e "  - Service [$svc]: \033[0;31mINACTIVE or NOT FOUND\033[0m"
        fi
    done

    echo -e "\n[6] NETWORK INTERFACES & IP"
    hostname -I 2>/dev/null | awk '{print "  - IP: " $0}' || ifconfig 2>/dev/null | grep "inet "

    echo -e "\n[7] TOP 5 PROCESSES BY MEMORY"
    ps aux --sort=-%mem | head -6

    echo -e "\n=================================================="
    echo "Health Check Complete. Report saved to: $LOG_FILE"
    echo "=================================================="
} | tee "$LOG_FILE"
