#!/usr/bin/env bash
# Author: Revanth Reddy
set -eu
export LC_ALL=C
echo "Revanth Reddy | 2601730075 | $(date)"
lscpu | awk -F: '/^Model name:/ {print "CPU:" $2} /^CPU\(s\):/ {print "Logical CPUs:" $2}'
echo "Cores: $(lscpu -p=SOCKET,CORE | grep -v '^#' | sort -u | wc -l)"
free -h | awk '/^Mem:/ {print "Memory (total / used):", $2, "/", $3}'
echo "Top processes (CPU %, PID, command)"
ps -eo pcpu=,pid=,comm= | sort -nr | head -3
echo "Report generated successfully."
