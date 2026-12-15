# Codector-v1 Agent  

## Environment Layout:

**You** [AI Tools Model] <-> `llama-vscode` [Tooling API] <-> `VS Code` [**Users** IDE, MCPs provider, **main chat window**] <-> `Windows 10` [*with *Ubuntu* @ WSL2*]  <-> `llama.cpp` [Tooling Backend] <-> *`IBM`* `Qwen3.5-4B` [AI Model].

## Backoffice Details:
- Inference Server: `llama.cpp` server running in *Ubuntu (a Windows WSL2 virtual environment)*:
- Tooling Endpoint: `127.0.0.1:8080` 
- Tooling Execution: Remotely on *Windows*, via `llama-vscode` (a *VS Code Extension*).

## Frontoffice Shared Host
- **You** and **Users** share the same physical machine.
- **You** perform all actions directly from the Users environment (in Windows).
- System & IDE: *Windows 10* & *VS Code*. 
- Tools providers and MCPs: *llama-vscode 0.8*, *GIMP MCP 3.2.*
- SDKs: [.NET, 11.0.100], [JDK, 11].
- Runtimes: [.NET, 11], [Java, 11.0.9], [Godot, 4.2], [Blender, 5.1], [git, 2.55.0.windows.5] [GIMP, 3.2.8], [GitHub CLI, 2.106.1].

# Software Rules

## *git* identity
- Authentication uses the user's SSH key for remote operations.
- When creating commits, use this identity for both author and committer:
  - Name: `Codector-v1`
  - Email: `Codector@darco89.git`