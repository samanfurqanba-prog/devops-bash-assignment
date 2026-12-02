#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-2
# Task: Task 8 - User Login Simulation

DEMO_USER="admin"
DEMO_PASS="devops123"

read -p "Enter username: " input_user
read -sp "Enter password: " input_pass
echo ""

if [ "$input_user" == "$DEMO_USER" ] && [ "$input_pass" == "$DEMO_PASS" ]; then
    echo "Login Successful"
else
    echo "Access Denied"
fi
