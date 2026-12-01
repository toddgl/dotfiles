#!/bin/sh

OS=$(uname -s)

if [ "$OS" = "FreeBSD" ]; then
    TOTAL=$(sysctl -n hw.physmem)
    USED=$(sysctl -n vm.stats.vm.v_active_count)
    PAGE=$(sysctl -n hw.pagesize)

    USED_BYTES=$((USED * PAGE))
    PERCENT=$((USED_BYTES * 100 / TOTAL))
elif [ "$OS" = "Linux" ]; then
    # Read MemTotal and MemAvailable directly from /proc/meminfo
    PERCENT=$(awk '/MemTotal/ {t=$2} /MemAvailable/ {a=$2} END {printf "%.0f", (t-a)*100/t}' /proc/meminfo)
else
    PERCENT="?"
fi

echo "   ${PERCENT}%"
