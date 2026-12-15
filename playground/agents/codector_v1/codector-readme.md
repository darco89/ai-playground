# CODECTOR
Codector is an AI Tools Model Agent based on Qwen3.5-4B (Q4) to use in VS Code via llama-vscode extension.
It does not have vision recognition features, but it can generate mediocre visuals.

# USER MANUAL

## Launch Qwen3.5 in llama.cpp:
- **Server** (`agents\codector_v1\model-launchers\qwen3.5-4B-twoodys-server.sh`)
- **Client** (`agents\codector_v1\model-launchers\qwen3.5-4B-twoodys-client.sh`)

## Configure AI Model with llama-vscode
Create and configure AI Models based of Qwen3.5, targetting llama.cpp endpoint.
Start working alongside Codector in VS Code, via llama-vscode Extension, by.

see
llama-shared-rules / llama-vscode-rules.md

## Initialize Codector
`Ctrl+Shift+A` opens llama-vscode panel, start a new chat to make sure codector replies.
run `init-codector` in order to load specific agent context and prepare vscode workspace to work with it.
