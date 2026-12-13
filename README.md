# ai-playground

> A local AI development environment for experimenting with agentic programming using llama.cpp and local language models.

## Overview

`ai-playground` is a workspace for developing and testing AI agents that can perform software engineering tasks locally. The project leverages:

- **llama.cpp**: High-performance inference engine for local LLMs
- **llama-vscode**: VS Code extension that enables AI agents in the IDE
- **Multiple LLMs**: Various open-source models for different use cases

### Tested Models

- **IBM Granite4.2-3B**: Fast inference, suitable for quick prototyping
- **Qwen3.5-4B Q4_K_M**: Good results so far
- **Qwen3.5-4B + mmproj F16**: Vision-enabled model for OCR and image understanding

### Tools & Frameworks

- **llama-vscode**: VS Code extension (version 0.8) that bridges the AI model with the IDE
- **llama.cpp**: Backend inference server running in Ubuntu@WSL2
- **Git**: Version control (2.55.0.windows.5)

### Runtime Environment

- **Windows 10**: Main development host
- **Ubuntu@WSL2**: Runs the llama.cpp inference server
- **SDKs**: .NET 11.0.100, JDK 11.0.9
- **Additional Tools**: Godot 4.2, Blender 5.1, GIMP 3.2.8

### Prerequisites

1. **llama.cpp** must be installed and accessible
2. **VS Code** with **llama-vscode extension** (version 0.8+)
3. **Windows 10** with **WSL2** Ubuntu environment
4. Sufficient VRAM (minimum 8GB recommended for most models)

### Step 1: Start the llama.cpp Server

On Ubuntu@WSL2, ensure the server is running:

```bash
# Example: Start Qwen3.5-4B with vision support
# Modify paths and model names as needed
./launch-scripts/qwen2.5coder-7B-codeknittle-server.sh
```

The server should be accessible at `http://127.0.0.1:8080`

### Step 2: Configure VS Code

1. Install **llama-vscode** extension (version 0.8+)
2. Configure extension to point to your local model directory
3. Ensure `llama.cpp` server is running at `localhost:8080`

### Step 3: Load a Model

- Open VS Code
- Load a model through the llama-vscode interface
- Select your desired model (e.g., Qwen3.5-4B)
- Verify the model is loaded successfully

### Quick Model Startup

The `launch-scripts/` directory contains pre-configured scripts for common models:

| Script | Model | Use Case |
|--------|-------|----------|
| `qwen2.5coder-7B-codeknittle-server.sh` | Qwen2.5-Coder-7B | Code generation agent |
| `qwen3.5-4B-twoodys-server.sh` | Qwen3.5-4B | General-purpose AI |
| `granite4.2-3B-codeknittle-server.sh` | Granite4.2-3B | Fast prototyping |

### Vision Model Configuration

For Qwen3.5-4B with vision capabilities (OCR, image understanding):

1. Download `mmproj-F16.gguf` from: https://huggingface.co/twoody/Qwen3.5-4B-GGUF
2. Place alongside the main `Qwen3.5-4B-Q4_K_M.gguf` file
3. Start server with `--mmproj` flag

```bash
llama-server -m path/to/Qwen3.5-4B.gguf --mmproj path/to/mmproj-F16.gguf
```

## Documentation

- **AGENTS.md**: Agent behavior and workflow guidelines
- **SOUL.md**: Agent persona and role definitions
- **USERS.md**: User interaction protocols
- **docs/**: Additional guides and technical documentation
- **llama-vs-code-rules.md**: persistent project/agent behaviour rules that get injected into the system prompt.

## Development Workflow

1. **Confirm**: Clarify requirements and verify understanding
2. **Investigate**: Research locally first, use external resources only when needed
3. **Plan**: Present a clear plan before execution
4. **Execute**: Follow the plan sequentially, stop on failures
5. **Report**: Summarize results concisely with verified information

## Troubleshooting

### Common Issues

- **Model not loading**: Check VRAM availability and model file paths
- **Connection errors**: Verify llama.cpp server is running at `localhost:8080`
- **Agent not responding**: Check agent context files in `agents/*/context/`

### Verified Resources

- Qwen3.5-4B Vision Setup: `docs/qwen35-4b-vision-llama-cpp.md`
- Agent Instructions: `agents/codeknittle/context/instructions/codeknittle-instructions-v1.md`

## License

[Add license information if applicable]

## Contributing

- Follow the development workflow outlined in `AGENTS.md`
- Create Pull Requests to the `development` branch
- Test changes in a feature branch before merging

---

*Last updated: 2024-12-19*

