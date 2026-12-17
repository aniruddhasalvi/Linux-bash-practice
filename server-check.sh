#!/bin/bash

NAME="Aniruddha"

echo "Welcome $NAME to Linux Server Monitoring!"

HOSTNAME=$(hostname)

echo "Server hostname: $HOSTNAME"

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Current disk usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -gt 80 ]; then
    echo "WARNING: High disk usage"
else
    echo "Disk usage is normal"
fi

echo "Operating System: $(uname -s)"
