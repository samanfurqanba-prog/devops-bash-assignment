#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-1
# Task: Task 6 - File Existence Checker

read -p "Enter file name or path: " filepath

if [ -f "$filepath" ]; then
    echo "File Found"
else
    echo "File Not Found"
fi
