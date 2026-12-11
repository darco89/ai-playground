#!/bin/bash
# Qwen3.5 Vision 4B Codeknittle Server
# Wrapper script for llama-server with model configuration

set -e # exit immediately if any command fails

MODEL_PATH="$HOME/AI/models/Qwen3.5-4B/twoodys/Qwen3.5-4B-Q4_K_M.gguf"
CHAT_TEMPLATE="$HOME/AI/models/Qwen3.5-4B/qwen_template.jinja"
SERVER_HOST="127.0.0.1"
SERVER_PORT="8080"

# --cache-type-k q8_0 \
# --cache-type-v q8_0 \
  
~/AI/llama.cpp/build/bin/llama-server \
  --model ~/AI/models/Qwen3.5-4B/Qwen3.5-4B-Q4_K_M.gguf \
  --mmproj ~/AI/models/Qwen3.5-4B/mmproj-F16.gguf \
  --host 127.0.0.1 \
  --port 8080 \
  -ngl 99 \
  -c 32768 \
  -np 1 \
  -fa on \
  --jinja 
