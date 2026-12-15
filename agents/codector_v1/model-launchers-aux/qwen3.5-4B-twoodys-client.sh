#!/bin/bash
# Qwen3.5 Vision 4B Codeknittle Client
# Wrapper script for llama-server with model configuration

set -e # exit immediately if any command fails

MODEL_PATH="$HOME/AI/models/Qwen3.5-4B/twoodys/Qwen3.5-4B-Q4_K_M.gguf"
#CHAT_TEMPLATE="$HOME/AI/models/Qwen3.5-4B/qwen_template.jinja"
SERVER_HOST="127.0.0.1"
SERVER_PORT="8080"

./build/bin/llama-server \
    -m "$MODEL_PATH" \
    --host "$SERVER_HOST" \
    --port "$SERVER_PORT" \
    -ngl 99 \
    -c 32768 \
    -np 1 \
    -fa on \
    --jinja 