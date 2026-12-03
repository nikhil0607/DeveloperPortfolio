#!/bin/bash
# Author: Nikhil Gupta
# Description: Prints a formatted system information report

echo "=============================================="
echo "Name: Nikhil Gupta | Roll No: 2601730264 | Date: $(date)"
echo "=============================================="

echo "CPU Model : $(lscpu | grep 'Model name' | sed 's/Model name:[ ]*//')"
echo "CPU Cores : $(nproc)"

echo "Memory    : $(free -h | awk '/Mem:/ {print "Total " $2 ", Used " $3}')"

echo "Top 3 processes by CPU:"
ps aux --sort=-%cpu | head -4

echo "=============================================="
echo "Report generated successfully"
