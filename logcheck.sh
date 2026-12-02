#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-2
# Task: Task 13 - Application Log Analyzer

printf "INFO: Application started\nWARNING: High memory detected\nERROR: Database connection failed\nINFO: User logged in\nERROR: Timeout while fetching API\n" > app.log

echo "=== ERROR MESSAGES ==="
grep "ERROR" app.log

error_count=$(grep -c "ERROR" app.log)
echo "Total Errors: $error_count"

if [ "$error_count" -gt 0 ]; then
    echo "Attention Required"
else
    echo "No Errors Found"
fi
