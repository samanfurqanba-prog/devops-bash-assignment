#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-1
# Task: Task 4 - File and Directory Creator

mkdir -p devops-project/app devops-project/logs devops-project/backup
touch devops-project/app/index.html
echo "Welcome to My DevOps Application" > devops-project/app/index.html

echo "Final Directory Structure:"
ls -R devops-project
