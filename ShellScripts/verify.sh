#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
bash Linux/collect.sh > Linux/hardware.txt
bash ShellScripts/sysinfo.sh | tee ShellScripts/sysinfo_output.txt
lsblk -d -o NAME,SIZE,ROTA,MODEL | grep -E '^(NAME|sd|nvme|vd)' || true
bash ShellScripts/backup.sh "$PWD"
archive=$(ls -t "$HOME"/DeveloperPortfolio_Backups/backup_*.tar.gz | head -1)
tar -xOzf "$archive" ./ShellScripts/sysinfo_output.txt | cmp - ShellScripts/sysinfo_output.txt
echo "Verified: archived system report matches the original."
tar -czf "$HOME/CSF-results-$(date +%s).tar.gz" Linux/commands_output.txt Linux/hardware.txt ShellScripts/sysinfo_output.txt
echo "Results saved in your home folder. Review before sharing."
