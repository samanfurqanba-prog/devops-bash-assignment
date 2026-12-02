#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-2
# Task: Task 12 - Disk Usage Alert

usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Current Root Disk Usage: ${usage}%"

if [ "$usage" -gt 80 ]; then
    echo "WARNING: Disk Usage High"
else
    echo "Disk Usage Normal"
fi
