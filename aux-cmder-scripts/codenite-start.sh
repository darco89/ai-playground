#!/usr/bin/env bash

# ============================================================
# 1. Initialize llama.cpp environment
# ============================================================

cd "$HOME/AI/llama.cpp" || {
    echo "ERROR: Could not access llama.cpp directory."
    exec bash -l
}

# ============================================================
# 2. Define llama-server command
# ============================================================

# bigger brother Codenite
# -m "$HOME/AI/models/Granite-4.2-8B/granite-4.2-8b-Q4_K_M.gguf"

# little brother Codenittle
# -m "$HOME/AI/models/Granite-4.2-8B/granite-4.2-8b-Q4_K_M.gguf"

llama_server_command=(
    ./build/bin/llama-server
    -m "$HOME/AI/models/Granite-4.2-3B/granite-4.2-3b-Q4_K_M.gguf"
    --host 127.0.0.1
    --port 8080
    # for Codenite
    #-ngl 32 -c 16384
    # for Codenittle
    -ngl 99 -c 16384
    # llama.cpp documents -t for generation and -tb for batch/prompt processing | CHECK llama_kv_cache LOG
    # -t 8 -tb 8
    #-b 2048 -ub 256
    -np 1
    -ctk q8_0
    -ctv q8_0
    -fa on
    --jinja
    # for Codenite
    # --no-reasoning-preserve
)

#// -ngl 30 -c 16384, -t 12, -tb 16 = 7.58t/s
#// -b 128 -ub 128
#// -fa on
#// avg t/s = +7t/s
#// cpu reached 80%
#// Memory stable 82%
#// GPU around 50% ( but 5,7 / 6,0 GB dedicated consumed)

# ============================================================
# 3. Check server status
# ============================================================

server_is_running() {
    timeout 1 bash -c 'echo > /dev/tcp/127.0.0.1/8080' 2>/dev/null
}

# ============================================================
# 4. Display server menu
# ============================================================

CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
RESET='\033[0m'

while true; do

    echo
    echo -e "${BLUE}========================================${RESET}"
    echo -e "       ${GREEN}Granite 4.2 8B - Server"${RESET}
    echo -e "${BLUE}========================================${RESET}"

    if server_is_running; then
        echo -e "  Server status: ${GREEN}RUNNING${RESET}"
    else
        echo -e "  Server status: ${YELLOW}STOPPED${RESET}"
    fi

    echo -e "${CYAN}----------------------------------------${RESET}"
    echo -e "  ${GREEN}1)${RESET} Start llama-server"
    echo "  8) WSL information"
    echo "  0) Enter Ubuntu shell"
    echo -e "${BLUE}========================================${RESET}"

    echo -n "Select a command: "
    read -r choice

    case "$choice" in

        1)
            if server_is_running; then
                echo -e "\n${YELLOW}A server is already accepting connections on port 8080.${RESET}"
                echo "No second instance will be started."
            else
                echo -e "\n${GREEN}Starting Granite 4.2 8B...${RESET}\n"

                "${llama_server_command[@]}"
                server_exit_code=$?

                echo
                echo -e "${YELLOW}llama-server exited with code: ${server_exit_code}${RESET}"
            fi
            ;;

        8)
            echo -e "\n${CYAN}WSL System Information${RESET}"
            uname -a
            echo "Available processors: $(nproc)"
            ;;

        0)
            echo -e "\n${GREEN}Entering Ubuntu shell...${RESET}"
            bash -l
            ;;

        *)
            echo -e "\n${RED}Invalid selection.${RESET}"
            ;;

    esac

    echo
    read -n 1 -s -r -p "Press any key to return to the menu..."
    echo

done