#!/bin/bash

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Current disk usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -gt 80 ]; then
    echo "WARNING: Disk usage if above 80%!"
else
    echo "Disk usage is normal."
fi
