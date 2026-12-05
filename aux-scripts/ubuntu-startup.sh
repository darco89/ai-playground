#!/usr/bin/env bash

# ============================================================
# 1. Define colors
# ============================================================

CYAN=$'\033[0;36m'
GREEN=$'\033[0;32m'
YELLOW=$'\033[0;33m'
RED=$'\033[0;31m'
RESET=$'\033[0m'

while true; do
    echo
    echo "========================================"
    echo "          Ubuntu Environment"
    echo "========================================"
    echo "  1) GPU monitor       (watch nvidia-smi)"
    echo "  2) GPU snapshot      (nvidia-smi)"
    echo "  3) Memory and swap   (free -h)"
    echo "  4) CPU information   (lscpu)"
    echo "  5) Process monitor   (top)"
    echo "  6) Take Diagnosis Snapshot"
    echo "  7) WSL information   (uname -a, nproc)"
    echo "  8) Edit aliases available "
    echo "  9) Restart Ubuntu "
    echo "  0) Enter Ubuntu shell"
    echo "========================================"

    read -rp "Select a command: " choice

    case "$choice" in
        1) watch -n 0.5 nvidia-smi ;;
        2) nvidia-smi ;;
        3) free -h ;;
        4) lscpu ;;
        5) top ;;
        6) diagnosis ;;
        7)
            uname -a
            echo "Available processors: $(nproc)"
            ;;
        8) code ~/.bash_aliases ;;
        9) 
            wsl -d Ubuntu ;;
        0) exec bash -l ;;
        *) echo "Invalid selection." ;;
    esac

    echo
    read -n 1 -s -r -p "Press any key to return to the menu..."
    echo
done