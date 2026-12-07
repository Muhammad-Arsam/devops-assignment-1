#!/bin/bash
# Prints a short system report

HOSTNAME_VAL=$(hostname)
DATE_VAL=$(date +%Y-%m-%d)

echo "Hostname: $HOSTNAME_VAL"
echo "Date: $DATE_VAL"
echo "Current user: $(whoami)"
echo "Disk usage of /:"
df -h /
