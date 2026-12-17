#!/bin/bash

SERVER=$(hostname)

TOTAL_RAM=$(free -h | awk '/^Mem:/ {print $2}')
AVAILABLE_RAM=$(free -h | awk '/^Mem:/ {print $7}')

echo "Server hostname: $SERVER"
echo "Total RAM: $TOTAL_RAM"
echo "Available RAM: $AVAILABLE_RAM"
