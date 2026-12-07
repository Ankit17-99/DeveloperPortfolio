#!/bin/bash

echo "================================"
echo "       SYSTEM INFORMATION"
echo "================================"

echo ""
echo "Date and Time:"
date

echo ""
echo "Current User:"
whoami

echo ""
echo "Operating System:"
grep PRETTY_NAME /etc/os-release

echo ""
echo "Kernel Information:"
uname -r

echo ""
echo "CPU Information:"
lscpu | grep -E 'Model name|CPU\(s\):' | head -2

echo ""
echo "Memory Information:"
free -h

echo ""
echo "Disk Information:"
df -h /

echo ""
echo "================================"
echo "     REPORT COMPLETED"
echo "================================"
