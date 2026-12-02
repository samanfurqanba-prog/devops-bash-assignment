#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-2
# Task: Task 11 - Server Health Monitoring

{
    echo "=== SERVER HEALTH REPORT ==="
    echo "Hostname: $(hostname)"
    echo ""
    echo "--- Disk Usage ---"
    df -h
    echo ""
    echo "--- Memory Usage ---"
    free -h
    echo ""
    echo "--- Uptime ---"
    uptime
    echo ""
    echo "--- Top 5 CPU Consuming Processes ---"
    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
} | tee health-report.txt
