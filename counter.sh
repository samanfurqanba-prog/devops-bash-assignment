#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-2
# Task: Task 9 - Number Counter

for i in {1..20}; do
    if [ $((i % 2)) -eq 0 ]; then
        echo "$i - Even"
    else
        echo "$i - Odd"
    fi
done
