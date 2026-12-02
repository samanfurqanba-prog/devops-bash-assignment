#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-2
# Task: Task 10 - Server Information Script

echo "Hostname     : $(hostname)"
echo "Current User : $(whoami)"
echo "OS Info      : $(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')"
echo "Date & Time  : $(date)"
echo "Uptime       : $(uptime -p)"
echo "IP Address   : $(hostname -I | awk '{print $1}')"
