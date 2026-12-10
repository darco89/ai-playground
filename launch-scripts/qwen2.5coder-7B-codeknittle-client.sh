#!/bin/bash
# Bartowski's Qwen2.5 Coder 7B Codeknittle Client
# Wrapper script for llama-server with model configuration

set -e # exit immediately if any command fails

MODEL_PATH="$HOME/AI/models/Qwen2.5-7B/Qwen2.5-7B-Q4_K_M.gguf"
SERVER_HOST="127.0.0.1"
SERVER_PORT="8080"

./build/bin/llama-client \
  -m "$MODEL_PATH" \
  -ngl 20 \
  -c 4096 \
  -t 8 -tb 8\
  -b 512 -tb 128
