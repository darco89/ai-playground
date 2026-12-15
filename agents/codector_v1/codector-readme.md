# Codector-v1
Codector is an AI Tools Model Agent based on Qwen3.5-4B (Q4) to use in VS Code via llama-vscode extension.
It does not have vision recognition features. v2 will include a mmproj.

# USER MANUAL
- lama-vscode Menu: `Ctrl+Shift+M`
- Llama-vscode Panel: `Ctrl+Shift+A`

## Launch Qwen3.5 in llama.cpp:
- **Server** (`agents\codector_v1\model-launchers\qwen3.5-4B-twoodys-server.sh`)
- **Client** (`agents\codector_v1\model-launchers\qwen3.5-4B-twoodys-client.sh`)

## Configure AI Models with llama-vscode ()
- Create and configure AI Models based of Qwen3.5, targetting llama.cpp endpoint.
- Configure it as your Tools Model for this Workspace.
- Start working alongside Codector in VS Code, via llama-vscode Extension, by.

see
llama-shared-rules / llama-vscode-rules.md

## Initialize Codector
`Ctrl+Shift+A` opens llama-vscode panel, start a new chat to make sure codector replies.
run `init-codector` in order to load specific agent context and prepare vscode workspace to work with it.
