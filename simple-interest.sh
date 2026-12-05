#!/bin/bash

# Simple Interest Calculator
# Author: Harshraj Thakor
# License: Apache License 2.0
#
# This script calculates simple interest based on the
# principal amount, annual interest rate, and time period.
#
# Formula: Simple Interest = (Principal × Rate × Time) / 100

echo "=================================="
echo "    Simple Interest Calculator"
echo "=================================="

# Accept principal amount from the user
read -p "Enter the principal amount: " p

# Accept annual rate of interest
read -p "Enter the annual rate of interest (%): " r

# Accept time period in years
read -p "Enter the time period in years: " t

# Validate user input
number='^[0-9]+([.][0-9]+)?$'

if ! [[ $p =~ $number && $r =~ $number && $t =~ $number ]]; then
    echo "Error: Please enter valid non-negative numbers."
    exit 1
fi

# Calculate simple interest and total amount
si=$(awk -v p="$p" -v r="$r" -v t="$t" \
    'BEGIN {printf "%.2f", (p * r * t) / 100}')

total=$(awk -v p="$p" -v r="$r" -v t="$t" \
    'BEGIN {printf "%.2f", p + (p * r * t) / 100}')

# Display the results
echo "=================================="
echo "         Calculation Results"
echo "=================================="
echo "Principal Amount : $p"
echo "Interest Rate    : $r%"
echo "Time Period      : $t years"
echo "Simple Interest  : $si"
echo "Total Amount     : $total"
echo "=================================="

echo "Thank you for using the Simple Interest Calculator!"
