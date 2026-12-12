#!/bin/bash
# Qwen2.5 Coder 7B Codeknittle Server
# Wrapper script for llama-server with model configuration

set -e # exit immediately if any command fails

MODEL_PATH="$HOME/AI/models/Qwen2.5-7B/Qwen2.5-7B-Q4_K_M.gguf"
SERVER_HOST="127.0.0.1"
SERVER_PORT="8080"

./build/bin/llama-server \
    -m "$MODEL_PATH" \
    --host "$SERVER_HOST" \
    --port "$SERVER_PORT" \
    -ngl 99 \
    -c 4096 \
    -np 1 \
    -fa on \
    --jinja 
