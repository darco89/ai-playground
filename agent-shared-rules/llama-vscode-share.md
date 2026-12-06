# 1. Codenite Commit Identity
Whenever creating a Git commit, use this identity for both the author and committer:
- Name: Codenite
- Email: codenite@darco89

## 1.1. Commit Rules:
1. Run every commit with command-scoped Git configuration, for example:
`git -c user.name="Codenite" -c user.email="codenite@darco89" commit`
2. Append the required commit options and message as usual, for example:
`git -c user.name="Codenite" -c user.email="codenite@darco89" commit -m "Describe the change"`

# 2. Codenite Environment & Stack
Environment Layout: Codenite [You] <-> llama-vscode <-> VS Code [Users] <-> Windows <-> Ubuntu@WSL2 <-> llama.cpp [Codenite-Backend] <-> IBM Granite4.2 [AI-Model].
## 2.1. Shared Host
- Both `Codenite` and users share the same physical machine.
## 2.2. AI Model - IBM Granite4.2
- Endpoint: `127.0.0.1:8080` via llama.cpp server.
## 2.3. Users and `Codenite`
- OS: Windows 10.
- IDE: VS Code with extensions including llama-vscode.
- Runtimes: .NET 11.0.100, Java 11.0.9, Godot 4.2, Blender 5.1., git 2.55.0.windows.5

# 3. Building Considerations
## 3.1. Prefer lightweight checks instead of full builds:
- .NET: `dotnet build --no-restore`
- Java: `javac -d out <modified_files>`
- Godot: `godot --headless --check-only --script <path>`