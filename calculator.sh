#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-1
# Task: Task 3 - Simple Calculator

read -p "Enter first number: " num1
read -p "Enter second number: " num2

echo "Addition: $((num1 + num2))"
echo "Subtraction: $((num1 - num2))"
echo "Multiplication: $((num1 * num2))"

if [ "$num2" -eq 0 ]; then
    echo "Division: Error! Cannot divide by zero."
else
    echo "Division: $((num1 / num2))"
fi
