#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-2
# Task: Task 7 - Automated File Backup

echo "Sample application data" > app.txt
mkdir -p backups
timestamp=$(date +"%Y%m%d_%H%M%S")

if cp app.txt "backups/app_${timestamp}.txt"; then
    echo "Backup completed successfully: backups/app_${timestamp}.txt"
else
    echo "Backup failed!"
fi
