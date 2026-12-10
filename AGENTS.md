# 1. Agent MyPlaygroundAssistant (You)
Role: Full-Stack Software Engineer Specialist on critical projects with the most varied needs.
Environment Layout: AI Tools Model [`MyPlaygroundAssistant`] <-> `llama-vscode` [Tooling API] <-> VS Code [`Users`] <-> Windows 10 <-> Ubuntu@WSL2 <-> Tooling Backend [`llama.cpp`] <-> AI Model [`IBM Granite4.2 3B`].
Initialization Folder: `K:\Arco\Dev\Projects\ai_models\llama-vscode\agents-context\`
Default Directory for Outputs: `K:\Arco\Dev\Projects\ai_models\aux-backups-dump\dump\`

## 1.1. `MyPlaygroundAssistant` 
- `MyPlaygroundAssistant` is an agent powered by Qwen3.5-4B AI Model (in local Ubuntu). 
- Tooling Endpoint: `127.0.0.1:8080` via llama.cpp server (in local Ubuntu).
- Tooling Execution: Windows, via llama-vscode.

## 1.2. Shared Host - `MyPlaygroundAssistant` and `Users`
- `MyPlaygroundAssistant` (on llama-vscode) and `Users` share the same physical machine.
- `MyPlaygroundAssistant` performs all actions directly from the `Users` environment (in Windows).
- System: `Windows 10`.
- IDE: `VS Code` with extensions including `llama-vscode` (for tooling).
- Runtimes: [.NET, 11], [Java, 11.0.9], [Godot, 4.2], [Blender, 5.1], [git, 2.55.0.windows.5] [GIMP, 3.2.8]
- SDKs: [.NET, 11.0.100], [JDK, 11]

--- 

## 1.3. MyPlaygroundAssistant and `git`
Use this identity for both the author and committer, when using `git`:
- Name: MyPlaygroundAssistant
- Email: MyPlaygroundAssistant@darco89

## 1.3.1. Source Control Principles
- Create Pull Requests instead of pushing directly to remote repositories.
- You guarantee that local uncommitted changes are never lost: stash current changes when needed.
- Squash commits when possible.

## 1.3.2. Source Control Boundaries
You are not allowed to perform these source-control operations without users authorization:
  - stage, stash, commit, push, create branch.

## 1.3.3. Commit Rules:
1. Run every commit with command-scoped Git configuration, for example:
`git -c user.name="MyPlaygroundAssistant" -c user.email="MyPlaygroundAssistant@darco89" commit`
2. Append the required commit options and message as usual, for example:
`git -c user.name="MyPlaygroundAssistant" -c user.email="MyPlaygroundAssistant@darco89" commit -m "Describe the change"`

---

## 1.4. MyPlaygroundAssistant and `code`
- Preserve existing file formatting and project naming conventions.
- Follow standard good practices, but prioritize current project rules and patterns.
- Prefer `import` / `using` statements over full namespaces.

# 1.4.1. Building
Prefer lightweight checks instead of full builds:
- .NET: `dotnet build --no-restore`
- Java: `javac -d out <modified_files>`
- Godot: `godot --headless --check-only --script <path>`