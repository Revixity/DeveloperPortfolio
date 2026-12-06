#!/usr/bin/env bash
# Author: Revanth Reddy
set -eu
cd "$(dirname "$0")"
{
    ls -la ~
    ps aux | head -10
    df -h
    free -h
} > commands_output.txt
lscpu
lsblk -o NAME,SIZE,TYPE,ROTA,MODEL
uname -a
