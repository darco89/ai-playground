#!/bin/bash
# Granite4.2 3B Codeknittle Server
# Wrapper script for llama-server with model configuration

set -e # exit immediately if any command fails

MODEL_PATH="$HOME/AI/models/Granite-4.2-8B/granite-4.2-8b-Q4_K_M.gguf"
SERVER_HOST="127.0.0.1"
SERVER_PORT="8080"

./build/bin/llama-server \
    -m "$MODEL_PATH" \
    --host "$SERVER_HOST" \
    --port "$SERVER_PORT" \
    -ngl 20 \
    -c 8192 \
    -np 1 \
    -fa on \
    --jinja
