#!/bin/bash
# Granite4.2 3B Codeknittle Client
# Wrapper script for llama-cli with model configuration

set -e # exit immediately if any command fails

MODEL_PATH="$HOME/AI/models/Granite-4.2-8B/granite-4.2-8b-Q4_K_M.gguf"
SERVER_HOST="127.0.0.1"
SERVER_PORT="8080"

./build/bin/llama-cli \
  -m "$MODEL_PATH" \
  --n-gpu-layers 20 \
  --ctx-size 4096 \
  --threads 4 \
  --batch-size 128 \
  --ubatch-size 128
