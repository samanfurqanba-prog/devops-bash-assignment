#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-1
# Task: Task 5 - Even or Odd Number Checker

read -p "Enter a number: " num

if [ $((num % 2)) -eq 0 ]; then
    echo "$num is Even"
else
    echo "$num is Odd"
fi
