#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-2
# Task: Task 14 - Website Availability Checker

read -p "Enter website URL (e.g., https://google.com): " url
status_code=$(curl -L -o /dev/null -s -w "%{http_code}" "$url")

echo "HTTP Status Code: $status_code"

if [ "$status_code" -ge 200 ] && [ "$status_code" -le 299 ]; then
    echo "Website is UP"
else
    echo "Website is DOWN or Unavailable"
fi
