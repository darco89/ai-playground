
#!/usr/bin/env bash

# ============================================================
# 1. Initialize llama.cpp environment
# ============================================================

cd "$HOME/AI/llama.cpp" || {
    echo "ERROR: Could not access llama.cpp directory."
    exec bash -l
}

# ============================================================
# 2. Define model commands
# ============================================================

granite_server_command=(
    ./build/bin/llama-server
    -m "$HOME/AI/models/Granite-4.2-8B/granite-4.2-8b-Q4_K_M.gguf"
    --host 127.0.0.1
    --port 8080
    -ngl 32 -c 16384
    -np 1
    -ctk q8_0
    -ctv q8_0
    -fa on
    --jinja
    --no-reasoning-preserve
)

granite_3b_server_command=(
    ./build/bin/llama-server
    -m "$HOME/AI/models/Granite-4.2-3B/granite-4.2-3b-Q4_K_M.gguf"
    --host 127.0.0.1
    --port 8080
    -ngl 99 -c 32768
    -np 1
  #  -ctk q8_0
  #  -ctv q8_0
    -fa on
    --jinja
  #  --no-reasoning-preserve
)

qwen_server_command=(
    ./build/bin/llama-server
    -m "$HOME/AI/models/Qwen2.5-Coder-7B-I/Qwen2.5-Coder-7B-Instruct-Q4_K_M.gguf"
    --host 127.0.0.1
    --port 8080
    -ngl 28 -c 16384
    -np 1
    -ctk q8_0
    -ctv q8_0
    -fa on
    --jinja
)

# ============================================================
# 3. Check server status
# ============================================================

server_is_running() {
    timeout 1 bash -c 'echo > /dev/tcp/127.0.0.1/8080' 2>/dev/null
}

# ============================================================
# 4. Start selected model
# ============================================================

start_server() {
    local model_name="$1"
    shift

    if server_is_running; then
        echo -e "\n${YELLOW}A server is already accepting connections on port 8080.${RESET}"
        echo "Stop the existing server before starting another model."
        return
    fi

    echo -e "\n${GREEN}Starting ${model_name}...${RESET}\n"

    "$@"
    server_exit_code=$?

    echo
    echo -e "${YELLOW}llama-server exited with code: ${server_exit_code}${RESET}"
}

# ============================================================
# 5. Display launcher menu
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
    echo -e "          ${GREEN}LLAMA MODEL LAUNCHER${RESET}"
    echo -e "${BLUE}========================================${RESET}"

    if server_is_running; then
        echo -e "  Server status: ${GREEN}RUNNING${RESET}"
    else
        echo -e "  Server status: ${YELLOW}STOPPED${RESET}"
    fi

    echo -e "${CYAN}----------------------------------------${RESET}"
    echo -e "  ${GREEN}1)${RESET} Start Granite 4.2 8B"
    echo -e "  ${GREEN}2)${RESET} Start Granite 4.2 3B"
    echo -e "  ${GREEN}3)${RESET} Start Qwen2.5-Coder 7B"
    echo -e "${CYAN}----------------------------------------${RESET}"
    echo "  8) WSL information"
    echo "  0) Enter Ubuntu shell"
    echo -e "${BLUE}========================================${RESET}"

    echo -n "Select a command: "
    read -r choice

    case "$choice" in

        1)
            start_server "Granite 4.2 8B" "${granite_server_command[@]}"
            ;;

        2)
            start_server "Granite 4.2 3B" "${granite_3b_server_command[@]}"
            ;;

        3)
            start_server "Qwen2.5-Coder 7B" "${qwen_server_command[@]}"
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
