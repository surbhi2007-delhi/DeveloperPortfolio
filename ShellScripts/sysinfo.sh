#!/bin/bash
# Author: Surbhi Kumari

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"
echo "Name: Surbhi Kumari"
echo "Roll Number: 2601420016"
echo "Date: $(date)"
echo

echo "CPU INFORMATION"
echo "CPU Model: $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"

cores=$(lscpu | awk -F: 'index($1,"Core(s) per socket") {gsub(/^[ \t]+/,"",$2); print $2}')
sockets=$(lscpu | awk -F: 'index($1,"Socket(s)") {gsub(/^[ \t]+/,"",$2); print $2}')

echo "Number of Cores: $((cores * sockets))"
echo

echo "MEMORY INFORMATION"
free -h | awk '/^Mem:/ {print "Total Memory: "$2 "\nUsed Memory: "$3}'
echo

echo "TOP 3 PROCESSES BY CPU USAGE"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo

echo "Report generated successfully."
