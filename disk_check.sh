#!/bin/bash
# Порог свободного места в процентах (по умолчанию 10)
threshold=${1:-10}

df -P -x tmpfs -x devtmpfs | awk 'NR>1' | while read -r fs size used avail pcent mount; do
    free=$((100 - ${pcent%\%}))
    if [ "$free" -lt "$threshold" ]; then
        echo "WARNING: $mount ($fs) has only $free% free space (threshold $threshold%)"
    else
        echo "OK: $mount ($fs) has $free% free space"
    fi
done

